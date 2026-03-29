const router = require('express').Router();
const { body, query } = require('express-validator');
const prisma = require('../../config/database');
const cloudinary = require('../../config/cloudinary');
const { authenticate, authorize, optionalAuth } = require('../../middleware/auth');
const multer = require('multer');
const slugify = require('slugify');
const { v4: uuidv4 } = require('uuid');

const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 5 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    cb(null, ['image/jpeg', 'image/png', 'image/webp'].includes(file.mimetype));
  },
});

// ══════════════════════════════════════════════════════════
//  GET /api/listings — Search & filter listings
// ══════════════════════════════════════════════════════════
router.get('/', optionalAuth, async (req, res, next) => {
  try {
    const {
      search, state, lga, city, neighbourhood,
      type, minPrice, maxPrice, bedrooms, bathrooms,
      furnished, petFriendly, parking,
      sort = 'newest', page = 1, limit = 20,
    } = req.query;

    const where = {
      status: 'ACTIVE',
    };

    if (search) {
      where.OR = [
        { title: { contains: search, mode: 'insensitive' } },
        { description: { contains: search, mode: 'insensitive' } },
        { address: { contains: search, mode: 'insensitive' } },
        { neighbourhood: { contains: search, mode: 'insensitive' } },
        { city: { contains: search, mode: 'insensitive' } },
      ];
    }

    if (state) where.state = state;
    if (lga) where.lga = lga;
    if (city) where.city = { contains: city, mode: 'insensitive' };
    if (neighbourhood) where.neighbourhood = { contains: neighbourhood, mode: 'insensitive' };
    if (type) where.type = type;
    if (minPrice || maxPrice) {
      where.rentAmount = {};
      if (minPrice) where.rentAmount.gte = parseInt(minPrice);
      if (maxPrice) where.rentAmount.lte = parseInt(maxPrice);
    }
    if (bedrooms) where.bedrooms = { gte: parseInt(bedrooms) };
    if (bathrooms) where.bathrooms = { gte: parseInt(bathrooms) };
    if (furnished === 'true') where.isFurnished = true;
    if (petFriendly === 'true') where.petFriendly = true;
    if (parking === 'true') where.hasParking = true;

    // Sort
    let orderBy;
    switch (sort) {
      case 'price_asc': orderBy = { rentAmount: 'asc' }; break;
      case 'price_desc': orderBy = { rentAmount: 'desc' }; break;
      case 'oldest': orderBy = { createdAt: 'asc' }; break;
      default: orderBy = [{ isFeatured: 'desc' }, { createdAt: 'desc' }];
    }

    const skip = (parseInt(page) - 1) * parseInt(limit);

    const [listings, total] = await Promise.all([
      prisma.listing.findMany({
        where,
        orderBy,
        skip,
        take: parseInt(limit),
        include: {
          images: { orderBy: { sortOrder: 'asc' }, take: 3 },
          landlord: {
            select: { id: true, fullName: true, profilePhotoUrl: true, isVerified: true },
          },
          _count: { select: { wishlists: true, inquiries: true } },
        },
      }),
      prisma.listing.count({ where }),
    ]);

    res.json({
      success: true,
      data: listings,
      meta: {
        total,
        page: parseInt(page),
        limit: parseInt(limit),
        totalPages: Math.ceil(total / parseInt(limit)),
      },
    });
  } catch (error) {
    next(error);
  }
});

// ── GET /api/listings/featured ────────────────────────────
router.get('/featured', async (req, res, next) => {
  try {
    const listings = await prisma.listing.findMany({
      where: {
        status: 'ACTIVE',
        isFeatured: true,
        OR: [
          { featuredUntil: null },
          { featuredUntil: { gt: new Date() } },
        ],
      },
      orderBy: { createdAt: 'desc' },
      take: 10,
      include: {
        images: { orderBy: { sortOrder: 'asc' }, take: 1 },
        landlord: {
          select: { id: true, fullName: true, isVerified: true },
        },
      },
    });

    res.json({ success: true, data: listings });
  } catch (error) {
    next(error);
  }
});

// ── GET /api/listings/:id — Single listing ────────────────
router.get('/:id', optionalAuth, async (req, res, next) => {
  try {
    const listing = await prisma.listing.findUnique({
      where: { id: req.params.id },
      include: {
        images: { orderBy: { sortOrder: 'asc' } },
        landlord: {
          select: {
            id: true, fullName: true, profilePhotoUrl: true,
            isVerified: true, createdAt: true,
            _count: { select: { listings: true, reviewsReceived: true } },
          },
        },
        _count: { select: { wishlists: true, inquiries: true, inspections: true } },
      },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    // Increment view count
    await prisma.listing.update({
      where: { id: listing.id },
      data: { viewCount: { increment: 1 } },
    });

    res.json({ success: true, data: listing });
  } catch (error) {
    next(error);
  }
});

// ══════════════════════════════════════════════════════════
//  POST /api/listings — Create listing (Landlord only)
// ══════════════════════════════════════════════════════════
router.post('/', authenticate, authorize('LANDLORD'), [
  body('title').trim().notEmpty(),
  body('description').trim().notEmpty(),
  body('type').notEmpty(),
  body('state').notEmpty(),
  body('lga').notEmpty(),
  body('address').trim().notEmpty(),
  body('rentAmount').isInt({ min: 1 }),
], async (req, res, next) => {
  try {
    const {
      title, description, type, state, lga, city, neighbourhood,
      address, latitude, longitude, rentAmount, paymentFrequency,
      agencyFee, cautionFee, serviceCharge, agreementFee,
      bedrooms, bathrooms, toilets, isFurnished, petFriendly,
      hasParking, amenities, houseRules, virtualTourUrl,
    } = req.body;

    // Check subscription listing limits
    const subscription = await prisma.subscription.findFirst({
      where: { landlordId: req.user.id, isActive: true },
      orderBy: { createdAt: 'desc' },
    });

    const activeListings = await prisma.listing.count({
      where: { landlordId: req.user.id, status: { in: ['ACTIVE', 'PENDING_REVIEW'] } },
    });

    const limits = { FREE: 3, BASIC: 10, PRO: Infinity };
    const plan = subscription?.plan || 'FREE';
    if (activeListings >= limits[plan]) {
      return res.status(403).json({
        success: false,
        message: `Your ${plan} plan allows up to ${limits[plan]} active listings. Please upgrade.`,
      });
    }

    const slug = slugify(`${title}-${uuidv4().slice(0, 6)}`, { lower: true, strict: true });

    const listing = await prisma.listing.create({
      data: {
        landlordId: req.user.id,
        title,
        slug,
        description,
        type,
        state,
        lga,
        city,
        neighbourhood,
        address,
        latitude: latitude ? parseFloat(latitude) : null,
        longitude: longitude ? parseFloat(longitude) : null,
        rentAmount: parseInt(rentAmount),
        paymentFrequency: paymentFrequency || 'YEARLY',
        agencyFee: parseInt(agencyFee) || 0,
        cautionFee: parseInt(cautionFee) || 0,
        serviceCharge: parseInt(serviceCharge) || 0,
        agreementFee: parseInt(agreementFee) || 0,
        bedrooms: parseInt(bedrooms) || 0,
        bathrooms: parseInt(bathrooms) || 0,
        toilets: parseInt(toilets) || 0,
        isFurnished: isFurnished === true,
        petFriendly: petFriendly === true,
        hasParking: hasParking === true,
        amenities: amenities || [],
        houseRules: houseRules || [],
        virtualTourUrl,
        status: 'PENDING_REVIEW',
      },
    });

    res.status(201).json({ success: true, data: listing });
  } catch (error) {
    next(error);
  }
});

// ── POST /api/listings/:id/images — Upload images ─────────
router.post('/:id/images', authenticate, authorize('LANDLORD'),
  upload.array('images', 20), async (req, res, next) => {
  try {
    const listing = await prisma.listing.findFirst({
      where: { id: req.params.id, landlordId: req.user.id },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    const uploadPromises = req.files.map((file, index) => {
      return new Promise((resolve, reject) => {
        const stream = cloudinary.uploader.upload_stream(
          {
            folder: `platform/listings/${listing.id}`,
            transformation: [
              { width: 1200, height: 800, crop: 'limit' },
              { quality: 'auto', fetch_format: 'auto' },
            ],
          },
          (error, result) => {
            if (error) reject(error);
            else resolve({ ...result, sortOrder: index });
          }
        );
        stream.end(file.buffer);
      });
    });

    const uploadResults = await Promise.all(uploadPromises);

    const images = await Promise.all(
      uploadResults.map((result) =>
        prisma.listingImage.create({
          data: {
            listingId: listing.id,
            cloudinaryUrl: result.secure_url,
            cloudinaryPublicId: result.public_id,
            sortOrder: result.sortOrder,
            isPrimary: result.sortOrder === 0,
          },
        })
      )
    );

    res.status(201).json({ success: true, data: images });
  } catch (error) {
    next(error);
  }
});

// ── PUT /api/listings/:id — Update listing ────────────────
router.put('/:id', authenticate, authorize('LANDLORD'), async (req, res, next) => {
  try {
    const listing = await prisma.listing.findFirst({
      where: { id: req.params.id, landlordId: req.user.id },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    const updated = await prisma.listing.update({
      where: { id: listing.id },
      data: req.body,
    });

    res.json({ success: true, data: updated });
  } catch (error) {
    next(error);
  }
});

// ── PATCH /api/listings/:id/status — Change status ────────
router.patch('/:id/status', authenticate, authorize('LANDLORD'), async (req, res, next) => {
  try {
    const { status } = req.body;
    const listing = await prisma.listing.findFirst({
      where: { id: req.params.id, landlordId: req.user.id },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    const updated = await prisma.listing.update({
      where: { id: listing.id },
      data: { status },
    });

    res.json({ success: true, data: updated });
  } catch (error) {
    next(error);
  }
});

// ── DELETE /api/listings/:id ──────────────────────────────
router.delete('/:id', authenticate, authorize('LANDLORD'), async (req, res, next) => {
  try {
    const listing = await prisma.listing.findFirst({
      where: { id: req.params.id, landlordId: req.user.id },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    await prisma.listing.update({
      where: { id: listing.id },
      data: { status: 'DELETED' },
    });

    res.json({ success: true, message: 'Listing deleted' });
  } catch (error) {
    next(error);
  }
});

// ── GET /api/listings/:id/analytics ───────────────────────
router.get('/:id/analytics', authenticate, authorize('LANDLORD'), async (req, res, next) => {
  try {
    const listing = await prisma.listing.findFirst({
      where: { id: req.params.id, landlordId: req.user.id },
      select: {
        id: true, title: true, viewCount: true, saveCount: true, inquiryCount: true,
        _count: {
          select: { wishlists: true, inquiries: true, inspections: true },
        },
      },
    });

    if (!listing) {
      return res.status(404).json({ success: false, message: 'Listing not found' });
    }

    res.json({ success: true, data: listing });
  } catch (error) {
    next(error);
  }
});

module.exports = router;
