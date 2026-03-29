const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate } = require('../../middleware/auth');

// GET /api/wishlist
router.get('/', authenticate, async (req, res, next) => {
  try {
    const wishlists = await prisma.wishlist.findMany({
      where: { tenantId: req.user.id },
      include: {
        listing: {
          include: {
            images: { take: 1, orderBy: { sortOrder: 'asc' } },
            landlord: { select: { fullName: true, isVerified: true } },
          },
        },
      },
      orderBy: { createdAt: 'desc' },
    });
    res.json({ success: true, data: wishlists });
  } catch (error) { next(error); }
});

// POST /api/wishlist
router.post('/', authenticate, async (req, res, next) => {
  try {
    const { listingId } = req.body;
    const wishlist = await prisma.wishlist.create({
      data: { tenantId: req.user.id, listingId },
    });
    await prisma.listing.update({
      where: { id: listingId },
      data: { saveCount: { increment: 1 } },
    });
    res.status(201).json({ success: true, data: wishlist });
  } catch (error) { next(error); }
});

// DELETE /api/wishlist/:listingId
router.delete('/:listingId', authenticate, async (req, res, next) => {
  try {
    await prisma.wishlist.deleteMany({
      where: { tenantId: req.user.id, listingId: req.params.listingId },
    });
    res.json({ success: true, message: 'Removed from wishlist' });
  } catch (error) { next(error); }
});

module.exports = router;
