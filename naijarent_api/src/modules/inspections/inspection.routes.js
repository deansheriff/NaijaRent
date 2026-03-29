const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate } = require('../../middleware/auth');

// POST /api/inspections
router.post('/', authenticate, async (req, res, next) => {
  try {
    const { listingId, scheduledAt, notes } = req.body;
    const listing = await prisma.listing.findUnique({ where: { id: listingId } });
    if (!listing) return res.status(404).json({ success: false, message: 'Listing not found' });

    const inspection = await prisma.inspection.create({
      data: {
        tenantId: req.user.id,
        landlordId: listing.landlordId,
        listingId,
        scheduledAt: new Date(scheduledAt),
        notes,
      },
    });

    await prisma.notification.create({
      data: {
        userId: listing.landlordId,
        type: 'INSPECTION',
        title: 'Inspection Request',
        message: `New inspection request for "${listing.title}"`,
        data: { inspectionId: inspection.id },
      },
    });

    res.status(201).json({ success: true, data: inspection });
  } catch (error) { next(error); }
});

// GET /api/inspections
router.get('/', authenticate, async (req, res, next) => {
  try {
    const where = req.user.role === 'LANDLORD'
      ? { landlordId: req.user.id }
      : { tenantId: req.user.id };

    const inspections = await prisma.inspection.findMany({
      where,
      include: {
        listing: { select: { id: true, title: true, address: true } },
        tenant: { select: { id: true, fullName: true, phone: true } },
      },
      orderBy: { scheduledAt: 'asc' },
    });
    res.json({ success: true, data: inspections });
  } catch (error) { next(error); }
});

// PATCH /api/inspections/:id
router.patch('/:id', authenticate, async (req, res, next) => {
  try {
    const { status, scheduledAt } = req.body;
    const inspection = await prisma.inspection.update({
      where: { id: req.params.id },
      data: { ...(status && { status }), ...(scheduledAt && { scheduledAt: new Date(scheduledAt) }) },
    });
    res.json({ success: true, data: inspection });
  } catch (error) { next(error); }
});

module.exports = router;
