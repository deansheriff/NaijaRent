const rateLimit = require('express-rate-limit');

/**
 * Create rate limiter
 * @param {number} windowMinutes - Window in minutes
 * @param {number} maxRequests - Max requests per window
 */
const rateLimiter = (windowMinutes = 15, maxRequests = 100) => {
  return rateLimit({
    windowMs: windowMinutes * 60 * 1000,
    max: maxRequests,
    standardHeaders: true,
    legacyHeaders: false,
    message: {
      success: false,
      message: 'Too many requests. Please try again later.',
    },
  });
};

module.exports = { rateLimiter };
