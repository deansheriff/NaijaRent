const crypto = require('crypto');
const prisma = require('../../config/database');

/**
 * Paystack Webhook Handler
 * POST /api/webhooks/paystack
 */
module.exports = async (req, res) => {
  try {
    // Verify webhook signature
    const hash = crypto
      .createHmac('sha512', process.env.PAYSTACK_WEBHOOK_SECRET || process.env.PAYSTACK_SECRET_KEY)
      .update(JSON.stringify(req.body))
      .digest('hex');

    if (hash !== req.headers['x-paystack-signature']) {
      return res.status(401).json({ message: 'Invalid signature' });
    }

    const event = req.body;
    console.log(`[Paystack Webhook] Event: ${event.event}`);

    switch (event.event) {
      case 'charge.success': {
        const { reference, metadata } = event.data;

        await prisma.payment.update({
          where: { paystackReference: reference },
          data: {
            status: 'SUCCESS',
            paystackTransId: event.data.id?.toString(),
          },
        });

        // Handle subscription payments
        if (metadata?.type === 'SUBSCRIPTION') {
          const plan = metadata.plan;
          const endsAt = new Date();
          endsAt.setMonth(endsAt.getMonth() + 1);

          await prisma.subscription.upsert({
            where: { id: metadata.subscriptionId || 'new' },
            create: {
              landlordId: metadata.userId,
              plan,
              amount: event.data.amount / 100,
              endsAt,
            },
            update: {
              plan,
              amount: event.data.amount / 100,
              endsAt,
              isActive: true,
            },
          });
        }

        // Handle listing boost
        if (metadata?.type === 'LISTING_BOOST') {
          const boostUntil = new Date();
          boostUntil.setDate(boostUntil.getDate() + 7);

          await prisma.listing.update({
            where: { id: metadata.listingId },
            data: { isFeatured: true, featuredUntil: boostUntil },
          });
        }

        // Notify user
        if (metadata?.userId) {
          await prisma.notification.create({
            data: {
              userId: metadata.userId,
              type: 'PAYMENT',
              title: 'Payment Successful',
              message: `Your payment of ₦${(event.data.amount / 100).toLocaleString()} was successful.`,
              data: { reference },
            },
          });
        }

        break;
      }

      case 'charge.failed': {
        const { reference } = event.data;
        await prisma.payment.update({
          where: { paystackReference: reference },
          data: { status: 'FAILED' },
        });
        break;
      }

      case 'refund.processed': {
        const { reference } = event.data;
        await prisma.payment.update({
          where: { paystackReference: reference },
          data: { status: 'REFUNDED' },
        });
        break;
      }
    }

    res.sendStatus(200);
  } catch (error) {
    console.error('[Paystack Webhook Error]', error);
    res.sendStatus(200); // Always return 200 to prevent retries
  }
};
