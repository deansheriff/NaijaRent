# NaijaRent

Full-stack apartment rental platform for the Nigerian market.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend (Mobile & Web) | Flutter (Dart) |
| Backend API | Node.js + Express.js |
| Database | PostgreSQL 16 + Redis 7 |
| ORM | Prisma |
| File Storage | Cloudinary |
| Payments | Paystack |
| Maps | OpenStreetMap (flutter_map) |
| Real-time Chat | Socket.io |
| Deployment | Docker + Coolify |

## Project Structure

```
├── naijarent_app/       # Flutter frontend (Android, iOS, Web)
├── naijarent_api/       # Node.js backend
├── docker-compose.yml   # Local development (Postgres + Redis + API)
└── README.md
```

## Quick Start

### Prerequisites
- Node.js 18+
- Flutter 3.x
- Docker & Docker Compose

### Backend Setup

```bash
# Start databases
docker-compose up -d postgres redis

# Install dependencies
cd naijarent_api
npm install

# Copy environment variables
cp .env.example .env
# Edit .env with your credentials

# Generate Prisma client & push schema
npx prisma generate
npx prisma db push

# Seed demo data
npm run db:seed

# Start dev server
npm run dev
```

### Flutter Setup

```bash
cd naijarent_app
flutter pub get
flutter run -d chrome    # Web
flutter run              # Mobile
```

### Demo Accounts

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@naijarent.com | Admin@NaijaRent2024! |
| Landlord | landlord@demo.com | Landlord@123 |
| Tenant | tenant@demo.com | Tenant@123 |

## Coolify Deployment

Use the `docker-compose.yml` at the root. Configure environment variables in Coolify for:
- `DATABASE_URL` — PostgreSQL connection string
- `REDIS_URL` — Redis connection string
- `JWT_SECRET` / `JWT_REFRESH_SECRET`
- `CLOUDINARY_*` — Cloudinary credentials
- `PAYSTACK_SECRET_KEY` — Paystack secret key

## License

Private — All rights reserved.
