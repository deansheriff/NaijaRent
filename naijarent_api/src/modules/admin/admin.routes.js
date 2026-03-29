const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate, authorize } = require('../../middleware/auth');

const adminAuth = [authenticate, authorize('ADMIN', 'SUPER_ADMIN')];

// ══════════════════════════════════════════════════════════
//  GET /api/admin/dashboard — Overview stats
// ══════════════════════════════════════════════════════════
router.get('/dashboard', adminAuth, async (req, res, next) => {
  try {
    const now = new Date();
    const thirtyDaysAgo = new Date(now - 30 * 24 * 60 * 60 * 1000);

    const [
      totalUsers, totalListings, activeListings, totalRevenue,
      newSignups, pendingVerifications, rentedThisMonth, activeDisputes,
    ] = await Promise.all([
      prisma.user.count(),
      prisma.listing.count(),
      prisma.listing.count({ where: { status: 'ACTIVE' } }),
      prisma.payment.aggregate({ where: { status: 'SUCCESS' }, _sum: { amount: true } }),
      prisma.user.count({ where: { createdAt: { gte: thirtyDaysAgo } } }),
      prisma.document.count({ where: { status: 'PENDING' } }),
      prisma.listing.count({ where: { status: 'RENTED', updatedAt: { gte: thirtyDaysAgo } } }),
      prisma.report.count({ where: { status: { in: ['OPEN', 'INVESTIGATING'] } } }),
    ]);

    // User breakdown
    const userBreakdown = await prisma.user.groupBy({
      by: ['role'],
      _count: { id: true },
    });

    // Listings by state (top 10)
    const listingsByState = await prisma.listing.groupBy({
      by: ['state'],
      _count: { id: true },
      where: { status: 'ACTIVE' },
      orderBy: { _count: { id: 'desc' } },
      take: 10,
    });

    res.json({
      success: true,
      data: {
        totalUsers,
        totalListings,
        activeListings,
        totalRevenue: totalRevenue._sum.amount || 0,
        newSignups,
        pendingVerifications,
        rentedThisMonth,
        activeDisputes,
        userBreakdown,
        listingsByState,
      },
    });
  } catch (error) { next(error); }
});

// ── GET /api/admin/users — User management ────────────────
router.get('/users', adminAuth, async (req, res, next) => {
  try {
    const { search, role, status, page = 1, limit = 20 } = req.query;
    const where = {};

    if (search) {
      where.OR = [
        { fullName: { contains: search, mode: 'insensitive' } },
        { email: { contains: search, mode: 'insensitive' } },
        { phone: { contains: search } },
      ];
    }
    if (role) where.role = role;
    if (status === 'verified') where.isVerified = true;
    if (status === 'suspended') where.isSuspended = true;
    if (status === 'banned') where.isBanned = true;

    const [users, total] = await Promise.all([
      prisma.user.findMany({
        where,
        select: {
          id: true, fullName: true, email: true, phone: true, role: true,
          isVerified: true, isSuspended: true, isBanned: true,
          profilePhotoUrl: true, createdAt: true, lastLoginAt: true,
          _count: { select: { listings: true, payments: true } },
        },
        orderBy: { createdAt: 'desc' },
        skip: (parseInt(page) - 1) * parseInt(limit),
        take: parseInt(limit),
      }),
      prisma.user.count({ where }),
    ]);

    res.json({ success: true, data: users, meta: { total, page: parseInt(page), limit: parseInt(limit) } });
  } catch (error) { next(error); }
});

// ── PATCH /api/admin/users/:id — Update user status ───────
router.patch('/users/:id', adminAuth, async (req, res, next) => {
  try {
    const { isVerified, isSuspended, isBanned } = req.body;
    const user = await prisma.user.update({
      where: { id: req.params.id },
      data: {
        ...(isVerified !== undefined && { isVerified }),
        ...(isSuspended !== undefined && { isSuspended }),
        ...(isBanned !== undefined && { isBanned }),
      },
    });

    // Log admin action
    await prisma.adminLog.create({
      data: {
        adminId: req.user.id,
        action: `User ${req.params.id} updated`,
        target: req.params.id,
        details: req.body,
      },
    });

    res.json({ success: true, data: user });
  } catch (error) { next(error); }
});

// ── GET /api/admin/listings — Listings management ─────────
router.get('/listings', adminAuth, async (req, res, next) => {
  try {
    const { status, state, page = 1, limit = 20 } = req.query;
    const where = {};
    if (status) where.status = status;
    if (state) where.state = state;

    const [listings, total] = await Promise.all([
      prisma.listing.findMany({
        where,
        include: {
          landlord: { select: { id: true, fullName: true, isVerified: true } },
          images: { take: 1 },
          _count: { select: { inquiries: true, wishlists: true } },
        },
        orderBy: { createdAt: 'desc' },
        skip: (parseInt(page) - 1) * parseInt(limit),
        take: parseInt(limit),
      }),
      prisma.listing.count({ where }),
    ]);

    res.json({ success: true, data: listings, meta: { total } });
  } catch (error) { next(error); }
});

// ── PATCH /api/admin/listings/:id — Approve/reject/feature ─
router.patch('/listings/:id', adminAuth, async (req, res, next) => {
  try {
    const { status, isFeatured, rejectionReason } = req.body;
    const data = {};

    if (status) {
      data.status = status;
      if (status === 'ACTIVE') data.publishedAt = new Date();
      if (status === 'REJECTED' && rejectionReason) data.rejectionReason = rejectionReason;
    }
    if (isFeatured !== undefined) data.isFeatured = isFeatured;

    const listing = await prisma.listing.update({
      where: { id: req.params.id },
      data,
    });

    // Notify landlord
    await prisma.notification.create({
      data: {
        userId: listing.landlordId,
        type: 'LISTING',
        title: status === 'ACTIVE' ? 'Listing Approved' : 'Listing Update',
        message: status === 'ACTIVE'
          ? `Your listing "${listing.title}" has been approved and is now live!`
          : status === 'REJECTED'
            ? `Your listing "${listing.title}" was rejected: ${rejectionReason}`
            : `Your listing "${listing.title}" has been updated by admin.`,
      },
    });

    await prisma.adminLog.create({
      data: {
        adminId: req.user.id,
        action: `Listing ${req.params.id} ${status || 'updated'}`,
        target: req.params.id,
        details: req.body,
      },
    });

    res.json({ success: true, data: listing });
  } catch (error) { next(error); }
});

// ── GET /api/admin/verification-queue ─────────────────────
router.get('/verification-queue', adminAuth, async (req, res, next) => {
  try {
    const documents = await prisma.document.findMany({
      where: { status: 'PENDING' },
      include: {
        user: { select: { id: true, fullName: true, email: true, role: true, profilePhotoUrl: true } },
      },
      orderBy: { createdAt: 'asc' },
    });
    res.json({ success: true, data: documents });
  } catch (error) { next(error); }
});

// ── PATCH /api/admin/documents/:id — Approve/reject document
router.patch('/documents/:id', adminAuth, async (req, res, next) => {
  try {
    const { status, rejectionReason } = req.body;

    const doc = await prisma.document.update({
      where: { id: req.params.id },
      data: {
        status,
        rejectionReason: status === 'REJECTED' ? rejectionReason : null,
        reviewedBy: req.user.id,
        reviewedAt: new Date(),
      },
    });

    // If approved, update user verification
    if (status === 'APPROVED') {
      await prisma.user.update({
        where: { id: doc.userId },
        data: { isVerified: true },
      });
    }

    await prisma.notification.create({
      data: {
        userId: doc.userId,
        type: 'VERIFICATION',
        title: status === 'APPROVED' ? 'Document Approved' : 'Document Rejected',
        message: status === 'APPROVED'
          ? 'Your document has been verified. You now have a verified badge!'
          : `Your document was rejected: ${rejectionReason}. Please re-upload.`,
      },
    });

    res.json({ success: true, data: doc });
  } catch (error) { next(error); }
});

// ── GET /api/admin/payments — Payment logs ────────────────
router.get('/payments', adminAuth, async (req, res, next) => {
  try {
    const { status, type, page = 1, limit = 20 } = req.query;
    const where = {};
    if (status) where.status = status;
    if (type) where.type = type;

    const [payments, total, revenue] = await Promise.all([
      prisma.payment.findMany({
        where,
        include: {
          user: { select: { id: true, fullName: true, email: true } },
          listing: { select: { id: true, title: true } },
        },
        orderBy: { createdAt: 'desc' },
        skip: (parseInt(page) - 1) * parseInt(limit),
        take: parseInt(limit),
      }),
      prisma.payment.count({ where }),
      prisma.payment.aggregate({ where: { status: 'SUCCESS' }, _sum: { amount: true } }),
    ]);

    res.json({
      success: true,
      data: payments,
      meta: { total, totalRevenue: revenue._sum.amount || 0 },
    });
  } catch (error) { next(error); }
});

// ── GET /api/admin/analytics — Analytics data ─────────────
router.get('/analytics', adminAuth, async (req, res, next) => {
  try {
    // Signups over last 30 days
    const thirtyDaysAgo = new Date(Date.now() - 30 * 24 * 60 * 60 * 1000);

    const signupsByDay = await prisma.$queryRaw`
      SELECT DATE(created_at) as date, COUNT(*) as count
      FROM users
      WHERE created_at >= ${thirtyDaysAgo}
      GROUP BY DATE(created_at)
      ORDER BY date ASC
    `;

    const listingsByState = await prisma.listing.groupBy({
      by: ['state'],
      _count: { id: true },
      where: { status: 'ACTIVE' },
      orderBy: { _count: { id: 'desc' } },
      take: 15,
    });

    const revenueByType = await prisma.payment.groupBy({
      by: ['type'],
      _sum: { amount: true },
      where: { status: 'SUCCESS' },
    });

    res.json({
      success: true,
      data: { signupsByDay, listingsByState, revenueByType },
    });
  } catch (error) { next(error); }
});

module.exports = router;
