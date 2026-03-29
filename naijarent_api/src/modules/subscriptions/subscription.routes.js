const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate, authorize } = require('../../middleware/auth');

// GET /api/subscriptions — Current subscription
router.get('/', authenticate, authorize('LANDLORD'), async (req, res, next) => {
  try {
    const subscription = await prisma.subscription.findFirst({
      where: { landlordId: req.user.id, isActive: true },
      orderBy: { createdAt: 'desc' },
    });
    res.json({ success: true, data: subscription || { plan: 'FREE', isActive: true } });
  } catch (error) { next(error); }
});

// GET /api/subscriptions/plans — Available plans
router.get('/plans', async (req, res) => {
  res.json({
    success: true,
    data: [
      { plan: 'FREE', price: 0, maxListings: 3, features: ['3 active listings', 'Basic analytics'] },
      { plan: 'BASIC', price: 5000, maxListings: 10, features: ['10 active listings', 'Priority support', 'Advanced analytics'] },
      { plan: 'PRO', price: 15000, maxListings: null, features: ['Unlimited listings', 'Featured placement', 'Priority support', 'Full analytics', 'Bulk upload'] },
    ],
  });
});

module.exports = router;
