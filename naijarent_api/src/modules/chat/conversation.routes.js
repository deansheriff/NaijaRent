const router = require('express').Router();
const prisma = require('../../config/database');
const { authenticate } = require('../../middleware/auth');

// GET /api/conversations
router.get('/', authenticate, async (req, res, next) => {
  try {
    const where = req.user.role === 'LANDLORD'
      ? { landlordId: req.user.id }
      : { tenantId: req.user.id };

    const conversations = await prisma.conversation.findMany({
      where,
      include: {
        tenant: { select: { id: true, fullName: true, profilePhotoUrl: true } },
        landlord: { select: { id: true, fullName: true, profilePhotoUrl: true } },
        listing: { select: { id: true, title: true } },
        messages: { take: 1, orderBy: { createdAt: 'desc' } },
      },
      orderBy: { updatedAt: 'desc' },
    });
    res.json({ success: true, data: conversations });
  } catch (error) { next(error); }
});

// GET /api/conversations/:id/messages
router.get('/:id/messages', authenticate, async (req, res, next) => {
  try {
    const { page = 1, limit = 50 } = req.query;
    const messages = await prisma.message.findMany({
      where: { conversationId: req.params.id },
      include: { sender: { select: { id: true, fullName: true, profilePhotoUrl: true } } },
      orderBy: { createdAt: 'desc' },
      skip: (parseInt(page) - 1) * parseInt(limit),
      take: parseInt(limit),
    });

    // Mark messages as read
    await prisma.message.updateMany({
      where: {
        conversationId: req.params.id,
        senderId: { not: req.user.id },
        isRead: false,
      },
      data: { isRead: true },
    });

    res.json({ success: true, data: messages.reverse() });
  } catch (error) { next(error); }
});

// POST /api/conversations/:id/messages
router.post('/:id/messages', authenticate, async (req, res, next) => {
  try {
    const { content } = req.body;
    const message = await prisma.message.create({
      data: {
        conversationId: req.params.id,
        senderId: req.user.id,
        content,
      },
      include: { sender: { select: { id: true, fullName: true } } },
    });

    // Update conversation timestamp
    await prisma.conversation.update({
      where: { id: req.params.id },
      data: { updatedAt: new Date() },
    });

    // Emit via Socket.io
    const io = req.app.get('io');
    if (io) {
      io.to(`conversation_${req.params.id}`).emit('new_message', message);
    }

    res.status(201).json({ success: true, data: message });
  } catch (error) { next(error); }
});

// POST /api/conversations — Create/find conversation
router.post('/', authenticate, async (req, res, next) => {
  try {
    const { landlordId, listingId } = req.body;

    let conversation = await prisma.conversation.findFirst({
      where: { tenantId: req.user.id, landlordId, listingId },
    });

    if (!conversation) {
      conversation = await prisma.conversation.create({
        data: { tenantId: req.user.id, landlordId, listingId },
      });
    }

    res.json({ success: true, data: conversation });
  } catch (error) { next(error); }
});

module.exports = router;
