const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate } = require('../../middleware/auth');
const { body } = require('express-validator');

// POST /api/inquiries
router.post('/', authenticate, [
  body('listingId').notEmpty(),
  body('message').trim().notEmpty(),
], async (req, res, next) => {
  try {
    const { listingId, message } = req.body;
    const listing = await prisma.listing.findUnique({ where: { id: listingId } });
    if (!listing) return res.status(404).json({ success: false, message: 'Listing not found' });

    const inquiry = await prisma.inquiry.create({
      data: {
        tenantId: req.user.id,
        landlordId: listing.landlordId,
        listingId,
        message,
      },
    });

    // Update listing inquiry count
    await prisma.listing.update({
      where: { id: listingId },
      data: { inquiryCount: { increment: 1 } },
    });

    // Create notification for landlord
    await prisma.notification.create({
      data: {
        userId: listing.landlordId,
        type: 'INQUIRY',
        title: 'New Inquiry',
        message: `You have a new inquiry for "${listing.title}"`,
        data: { inquiryId: inquiry.id, listingId },
      },
    });

    res.status(201).json({ success: true, data: inquiry });
  } catch (error) { next(error); }
});

// GET /api/inquiries — Get my inquiries
router.get('/', authenticate, async (req, res, next) => {
  try {
    const where = req.user.role === 'LANDLORD'
      ? { landlordId: req.user.id }
      : { tenantId: req.user.id };

    const inquiries = await prisma.inquiry.findMany({
      where,
      include: {
        listing: { select: { id: true, title: true } },
        tenant: { select: { id: true, fullName: true, profilePhotoUrl: true } },
        landlord: { select: { id: true, fullName: true } },
      },
      orderBy: { createdAt: 'desc' },
    });

    res.json({ success: true, data: inquiries });
  } catch (error) { next(error); }
});

// PATCH /api/inquiries/:id — Update status
router.patch('/:id', authenticate, async (req, res, next) => {
  try {
    const { status } = req.body;
    const inquiry = await prisma.inquiry.update({
      where: { id: req.params.id },
      data: { status },
    });
    res.json({ success: true, data: inquiry });
  } catch (error) { next(error); }
});

module.exports = router;
