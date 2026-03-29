const router = require('express').Router();
const crypto = require('crypto');
const prisma = require('../../config/database');
const { authenticate } = require('../../middleware/auth');

// POST /api/payments/initialize — Initialize Paystack payment
router.post('/initialize', authenticate, async (req, res, next) => {
  try {
    const { amount, type, listingId, metadata } = req.body;

    const reference = `NR-${Date.now()}-${crypto.randomBytes(4).toString('hex')}`;

    // Initialize Paystack transaction
    const paystackRes = await fetch('https://api.paystack.co/transaction/initialize', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${process.env.PAYSTACK_SECRET_KEY}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        email: req.user.email,
        amount: amount * 100, // Paystack uses kobo
        reference,
        currency: 'NGN',
        metadata: {
          userId: req.user.id,
          type,
          listingId,
          ...metadata,
        },
      }),
    });

    const paystackData = await paystackRes.json();

    if (!paystackData.status) {
      return res.status(400).json({ success: false, message: paystackData.message });
    }

    // Create payment record
    await prisma.payment.create({
      data: {
        userId: req.user.id,
        listingId,
        paystackReference: reference,
        amount,
        type,
        status: 'PENDING',
        metadata: metadata || {},
      },
    });

    res.json({
      success: true,
      data: {
        authorizationUrl: paystackData.data.authorization_url,
        accessCode: paystackData.data.access_code,
        reference,
      },
    });
  } catch (error) { next(error); }
});

// POST /api/payments/verify — Verify Paystack payment
router.post('/verify', authenticate, async (req, res, next) => {
  try {
    const { reference } = req.body;

    const paystackRes = await fetch(`https://api.paystack.co/transaction/verify/${reference}`, {
      headers: { 'Authorization': `Bearer ${process.env.PAYSTACK_SECRET_KEY}` },
    });

    const paystackData = await paystackRes.json();

    if (paystackData.data.status === 'success') {
      await prisma.payment.update({
        where: { paystackReference: reference },
        data: {
          status: 'SUCCESS',
          paystackTransId: paystackData.data.id?.toString(),
        },
      });

      res.json({ success: true, message: 'Payment verified', data: paystackData.data });
    } else {
      await prisma.payment.update({
        where: { paystackReference: reference },
        data: { status: 'FAILED' },
      });

      res.status(400).json({ success: false, message: 'Payment failed' });
    }
  } catch (error) { next(error); }
});

// GET /api/payments/history
router.get('/history', authenticate, async (req, res, next) => {
  try {
    const payments = await prisma.payment.findMany({
      where: { userId: req.user.id },
      include: { listing: { select: { id: true, title: true } } },
      orderBy: { createdAt: 'desc' },
    });
    res.json({ success: true, data: payments });
  } catch (error) { next(error); }
});

module.exports = router;
