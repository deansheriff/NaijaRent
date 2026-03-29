require('dotenv').config();

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const compression = require('compression');
const cookieParser = require('cookie-parser');
const { createServer } = require('http');
const { Server } = require('socket.io');

// ── Route Imports ────────────────────────────────────────
const authRoutes = require('./modules/auth/auth.routes');
const userRoutes = require('./modules/users/user.routes');
const listingRoutes = require('./modules/listings/listing.routes');
const wishlistRoutes = require('./modules/wishlist/wishlist.routes');
const inquiryRoutes = require('./modules/inquiries/inquiry.routes');
const inspectionRoutes = require('./modules/inspections/inspection.routes');
const conversationRoutes = require('./modules/chat/conversation.routes');
const paymentRoutes = require('./modules/payments/payment.routes');
const subscriptionRoutes = require('./modules/subscriptions/subscription.routes');
const notificationRoutes = require('./modules/notifications/notification.routes');
const adminRoutes = require('./modules/admin/admin.routes');

// ── Middleware Imports ───────────────────────────────────
const { errorHandler } = require('./middleware/errorHandler');
const { rateLimiter } = require('./middleware/rateLimiter');

// ── App Setup ────────────────────────────────────────────
const app = express();
const httpServer = createServer(app);

// ── Socket.io Setup ──────────────────────────────────────
const io = new Server(httpServer, {
  cors: {
    origin: process.env.FRONTEND_URL || 'http://localhost:8080',
    methods: ['GET', 'POST'],
    credentials: true,
  },
});

// Make io accessible in routes
app.set('io', io);

// ── Socket.io Connection Handler ─────────────────────────
io.on('connection', (socket) => {
  console.log(`[Socket] User connected: ${socket.id}`);

  socket.on('join_conversation', (conversationId) => {
    socket.join(`conversation_${conversationId}`);
    console.log(`[Socket] ${socket.id} joined conversation ${conversationId}`);
  });

  socket.on('leave_conversation', (conversationId) => {
    socket.leave(`conversation_${conversationId}`);
  });

  socket.on('send_message', (data) => {
    io.to(`conversation_${data.conversationId}`).emit('new_message', data);
  });

  socket.on('typing', (data) => {
    socket.to(`conversation_${data.conversationId}`).emit('user_typing', data);
  });

  socket.on('disconnect', () => {
    console.log(`[Socket] User disconnected: ${socket.id}`);
  });
});

// ── Global Middleware ────────────────────────────────────
app.use(helmet());
app.use(compression());
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:8080',
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization'],
}));
app.use(morgan('dev'));
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));
app.use(cookieParser());

// ── Rate Limiting ────────────────────────────────────────
app.use('/api/auth', rateLimiter(15, 30)); // 30 requests per 15 min for auth
app.use('/api', rateLimiter(15, 200));     // 200 requests per 15 min general

// ── Health Check ─────────────────────────────────────────
app.get('/health', (req, res) => {
  res.json({
    status: 'ok',
    name: 'NaijaRent API',
    version: '1.0.0',
    timestamp: new Date().toISOString(),
  });
});

// ── API Routes ───────────────────────────────────────────
app.use('/api/auth', authRoutes);
app.use('/api/users', userRoutes);
app.use('/api/listings', listingRoutes);
app.use('/api/wishlist', wishlistRoutes);
app.use('/api/inquiries', inquiryRoutes);
app.use('/api/inspections', inspectionRoutes);
app.use('/api/conversations', conversationRoutes);
app.use('/api/payments', paymentRoutes);
app.use('/api/subscriptions', subscriptionRoutes);
app.use('/api/notifications', notificationRoutes);
app.use('/api/admin', adminRoutes);

// ── Paystack Webhook (raw body needed) ───────────────────
app.post('/api/webhooks/paystack',
  express.raw({ type: 'application/json' }),
  require('./modules/payments/payment.webhook')
);

// ── 404 Handler ──────────────────────────────────────────
app.use('*', (req, res) => {
  res.status(404).json({
    success: false,
    message: `Route ${req.originalUrl} not found`,
  });
});

// ── Error Handler ────────────────────────────────────────
app.use(errorHandler);

// ── Start Server ─────────────────────────────────────────
const PORT = process.env.PORT || 3000;

httpServer.listen(PORT, () => {
  console.log(`
╔═══════════════════════════════════════════╗
║  🏠 NaijaRent API Server                 ║
║  Running on port ${PORT}                    ║
║  Environment: ${process.env.NODE_ENV || 'development'}            ║
║  ${new Date().toISOString()}    ║
╚═══════════════════════════════════════════╝
  `);
});

module.exports = { app, httpServer, io };
