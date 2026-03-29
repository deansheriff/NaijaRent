const router = require('express').Router();
const { body } = require('express-validator');
const prisma = require('../../config/database');
const cloudinary = require('../../config/cloudinary');
const { authenticate } = require('../../middleware/auth');
const multer = require('multer');

const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 5 * 1024 * 1024 }, // 5MB
  fileFilter: (req, file, cb) => {
    const allowed = ['image/jpeg', 'image/png', 'image/webp', 'application/pdf'];
    cb(null, allowed.includes(file.mimetype));
  },
});

// ── PUT /api/users/me — Update profile ───────────────────
router.put('/me', authenticate, async (req, res, next) => {
  try {
    const { fullName, phone, stateOfOrigin, occupation, budgetMin, budgetMax, preferredState, preferredLga } = req.body;

    const user = await prisma.user.update({
      where: { id: req.user.id },
      data: {
        ...(fullName && { fullName }),
        ...(phone && { phone }),
        ...(stateOfOrigin && { stateOfOrigin }),
        ...(occupation && { occupation }),
        ...(budgetMin !== undefined && { budgetMin: parseInt(budgetMin) }),
        ...(budgetMax !== undefined && { budgetMax: parseInt(budgetMax) }),
        ...(preferredState && { preferredState }),
        ...(preferredLga && { preferredLga }),
      },
      select: {
        id: true, fullName: true, email: true, phone: true, role: true,
        profilePhotoUrl: true, stateOfOrigin: true, occupation: true,
        isVerified: true, budgetMin: true, budgetMax: true,
        preferredState: true, preferredLga: true,
      },
    });

    res.json({ success: true, data: user });
  } catch (error) {
    next(error);
  }
});

// ── POST /api/users/upload-photo — Profile photo ─────────
router.post('/upload-photo', authenticate, upload.single('photo'), async (req, res, next) => {
  try {
    if (!req.file) {
      return res.status(400).json({ success: false, message: 'No file uploaded' });
    }

    // Upload to Cloudinary
    const result = await new Promise((resolve, reject) => {
      const stream = cloudinary.uploader.upload_stream(
        {
          folder: `platform/users/${req.user.id}/profile`,
          transformation: [
            { width: 400, height: 400, crop: 'fill', gravity: 'face' },
            { quality: 'auto', fetch_format: 'auto' },
          ],
        },
        (error, result) => {
          if (error) reject(error);
          else resolve(result);
        }
      );
      stream.end(req.file.buffer);
    });

    const user = await prisma.user.update({
      where: { id: req.user.id },
      data: { profilePhotoUrl: result.secure_url },
      select: { id: true, profilePhotoUrl: true },
    });

    res.json({ success: true, data: user });
  } catch (error) {
    next(error);
  }
});

// ── POST /api/users/upload-document — ID/ownership doc ───
router.post('/upload-document', authenticate, upload.single('document'), async (req, res, next) => {
  try {
    if (!req.file) {
      return res.status(400).json({ success: false, message: 'No file uploaded' });
    }

    const { type } = req.body; // NIN, VOTERS_CARD, etc.
    if (!type) {
      return res.status(400).json({ success: false, message: 'Document type is required' });
    }

    // Upload to Cloudinary (signed, private for sensitive docs)
    const result = await new Promise((resolve, reject) => {
      const stream = cloudinary.uploader.upload_stream(
        {
          folder: `platform/users/${req.user.id}/documents`,
          resource_type: 'auto',
          type: 'private', // Private delivery for sensitive docs
          transformation: [{ quality: 'auto' }],
        },
        (error, result) => {
          if (error) reject(error);
          else resolve(result);
        }
      );
      stream.end(req.file.buffer);
    });

    const document = await prisma.document.create({
      data: {
        userId: req.user.id,
        type,
        cloudinaryUrl: result.secure_url,
        cloudinaryPublicId: result.public_id,
      },
    });

    res.status(201).json({ success: true, data: document });
  } catch (error) {
    next(error);
  }
});

module.exports = router;
