#!/bin/sh
set -e

echo "🔄 Running Prisma DB push..."
npx prisma db push --skip-generate

echo "🌱 Seeding database..."
node prisma/seed.js || echo "⚠️  Seed skipped (may already exist)"

echo "🚀 Starting NaijaRent API..."
if [ "$NODE_ENV" = "production" ]; then
  exec node src/app.js
else
  exec npx nodemon src/app.js
fi
