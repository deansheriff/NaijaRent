const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');

const prisma = new PrismaClient();

async function main() {
  console.log('🌱 Seeding NaijaRent database...\n');

  // ── Super Admin ────────────────────────────────────────
  const adminPassword = await bcrypt.hash('Admin@NaijaRent2024!', 12);
  const admin = await prisma.user.upsert({
    where: { email: 'admin@naijarent.com' },
    update: {},
    create: {
      email: 'admin@naijarent.com',
      fullName: 'NaijaRent Admin',
      passwordHash: adminPassword,
      role: 'SUPER_ADMIN',
      isVerified: true,
      isEmailVerified: true,
    },
  });
  console.log('✅ Super Admin created:', admin.email);

  // ── Demo Landlord ──────────────────────────────────────
  const landlordPassword = await bcrypt.hash('Landlord@123', 12);
  const landlord = await prisma.user.upsert({
    where: { email: 'landlord@demo.com' },
    update: {},
    create: {
      email: 'landlord@demo.com',
      phone: '+2348012345678',
      fullName: 'Adeleke Properties',
      passwordHash: landlordPassword,
      role: 'LANDLORD',
      isVerified: true,
      isEmailVerified: true,
      stateOfOrigin: 'Lagos',
    },
  });
  console.log('✅ Demo Landlord created:', landlord.email);

  // Create free subscription for landlord
  await prisma.subscription.upsert({
    where: { id: 'demo-sub' },
    update: {},
    create: {
      id: 'demo-sub',
      landlordId: landlord.id,
      plan: 'FREE',
    },
  });

  // ── Demo Tenant ────────────────────────────────────────
  const tenantPassword = await bcrypt.hash('Tenant@123', 12);
  const tenant = await prisma.user.upsert({
    where: { email: 'tenant@demo.com' },
    update: {},
    create: {
      email: 'tenant@demo.com',
      phone: '+2349087654321',
      fullName: 'Chinedu Okafor',
      passwordHash: tenantPassword,
      role: 'TENANT',
      isVerified: true,
      isEmailVerified: true,
      stateOfOrigin: 'Anambra',
      occupation: 'Software Developer',
      budgetMin: 500000,
      budgetMax: 3000000,
      preferredState: 'Lagos',
      preferredLga: 'Eti-Osa',
    },
  });
  console.log('✅ Demo Tenant created:', tenant.email);

  // ── Demo Listings ──────────────────────────────────────
  const listings = [
    {
      title: 'Luxury 3 Bedroom Flat in Lekki Phase 1',
      slug: 'luxury-3-bedroom-flat-lekki-phase-1',
      description: 'Beautiful and well-maintained 3-bedroom flat located in a serene environment in Lekki Phase 1. The apartment features modern finishes, spacious rooms with ensuite bathrooms, a large living area, and a fully fitted kitchen. The compound has 24/7 security, ample parking space, and a backup generator.',
      type: 'THREE_BEDROOM',
      state: 'Lagos',
      lga: 'Eti-Osa',
      city: 'Lekki',
      neighbourhood: 'Lekki Phase 1',
      address: '12A Freedom Way, Lekki Phase 1',
      latitude: 6.4326,
      longitude: 3.4767,
      rentAmount: 3500000,
      paymentFrequency: 'YEARLY',
      agencyFee: 350000,
      cautionFee: 350000,
      serviceCharge: 500000,
      agreementFee: 100000,
      bedrooms: 3,
      bathrooms: 3,
      toilets: 4,
      status: 'ACTIVE',
      isFeatured: true,
      amenities: JSON.stringify([
        'NEPA / PHCN Light', 'Generator / Inverter', 'Prepaid Meter',
        'Water Supply', 'Borehole', 'Security Guard', 'Gated Estate',
        'Parking Space', 'POP Ceiling', 'Tiled Floor', 'Wardrobes',
        'Kitchen Cabinets', 'Water Heater', 'Ensuite Rooms',
      ]),
      publishedAt: new Date(),
    },
    {
      title: 'Spacious Mini Flat in Yaba',
      slug: 'spacious-mini-flat-yaba',
      description: 'A well-finished mini flat in a quiet area of Yaba. Close to University of Lagos and major bus stops. Features a bedroom, living room, kitchen, and modern bathroom.',
      type: 'MINI_FLAT',
      state: 'Lagos',
      lga: 'Yaba',
      city: 'Lagos Mainland',
      neighbourhood: 'Yaba',
      address: '5 Ogunlana Drive, Yaba',
      latitude: 6.5095,
      longitude: 3.3711,
      rentAmount: 800000,
      paymentFrequency: 'YEARLY',
      agencyFee: 80000,
      cautionFee: 80000,
      serviceCharge: 0,
      agreementFee: 50000,
      bedrooms: 1,
      bathrooms: 1,
      toilets: 1,
      status: 'ACTIVE',
      isFeatured: true,
      amenities: JSON.stringify([
        'NEPA / PHCN Light', 'Prepaid Meter', 'Water Supply',
        'POP Ceiling', 'Tiled Floor', 'Wardrobes',
      ]),
      publishedAt: new Date(),
    },
    {
      title: 'Modern Self-Contained in Wuse 2',
      slug: 'modern-self-contained-wuse-2',
      description: 'A modern self-contained apartment in the heart of Wuse 2, Abuja. Perfect for young professionals. Close to Wuse Market and major amenities.',
      type: 'SELF_CONTAINED',
      state: 'FCT - Abuja',
      lga: 'Municipal Area Council',
      city: 'Abuja',
      neighbourhood: 'Wuse 2',
      address: '8 Aminu Kano Crescent, Wuse 2',
      latitude: 9.0574,
      longitude: 7.4897,
      rentAmount: 600000,
      paymentFrequency: 'YEARLY',
      agencyFee: 60000,
      cautionFee: 60000,
      serviceCharge: 100000,
      agreementFee: 50000,
      bedrooms: 1,
      bathrooms: 1,
      toilets: 1,
      status: 'ACTIVE',
      amenities: JSON.stringify([
        'NEPA / PHCN Light', 'Generator / Inverter', 'Borehole',
        'Security Guard', 'Tiled Floor',
      ]),
      publishedAt: new Date(),
    },
    {
      title: 'Executive 4 Bedroom Duplex in GRA',
      slug: 'executive-4-bedroom-duplex-gra-ph',
      description: 'An executive 4-bedroom duplex in GRA, Port Harcourt. Features spacious bedrooms, a boys quarter, private parking, and a lush garden. In a secure estate with 24/7 security.',
      type: 'DUPLEX',
      state: 'Rivers',
      lga: 'Port Harcourt',
      city: 'Port Harcourt',
      neighbourhood: 'GRA Phase 2',
      address: '15 Aba-Owerri Road, GRA Phase 2',
      latitude: 4.8156,
      longitude: 7.0498,
      rentAmount: 5000000,
      paymentFrequency: 'YEARLY',
      agencyFee: 500000,
      cautionFee: 500000,
      serviceCharge: 800000,
      agreementFee: 150000,
      bedrooms: 4,
      bathrooms: 4,
      toilets: 5,
      hasParking: true,
      status: 'ACTIVE',
      amenities: JSON.stringify([
        'NEPA / PHCN Light', 'Generator / Inverter', 'Borehole',
        'Security Guard', 'Gated Estate', 'Parking Space', 'Boys Quarter',
        'Garden', 'POP Ceiling', 'Tiled Floor', 'Wardrobes',
        'Kitchen Cabinets', 'Water Heater', 'Ensuite Rooms',
      ]),
      publishedAt: new Date(),
    },
    {
      title: 'Affordable Studio Apartment in Ikeja',
      slug: 'affordable-studio-apartment-ikeja',
      description: 'A clean and affordable studio apartment in Ikeja, Lagos. Ideal for single professionals or students. Close to the airport and Ikeja City Mall.',
      type: 'STUDIO_APARTMENT',
      state: 'Lagos',
      lga: 'Ikeja',
      city: 'Lagos',
      neighbourhood: 'Ikeja GRA',
      address: '22 Allen Avenue, Ikeja',
      latitude: 6.6018,
      longitude: 3.3515,
      rentAmount: 1200000,
      paymentFrequency: 'YEARLY',
      agencyFee: 120000,
      cautionFee: 120000,
      serviceCharge: 200000,
      agreementFee: 50000,
      bedrooms: 0,
      bathrooms: 1,
      toilets: 1,
      isFurnished: true,
      status: 'ACTIVE',
      amenities: JSON.stringify([
        'NEPA / PHCN Light', 'Prepaid Meter', 'Water Supply',
        'POP Ceiling', 'Tiled Floor', 'Furnished',
      ]),
      publishedAt: new Date(),
    },
  ];

  for (const listing of listings) {
    await prisma.listing.upsert({
      where: { slug: listing.slug },
      update: {},
      create: {
        ...listing,
        landlordId: landlord.id,
        amenities: JSON.parse(listing.amenities),
      },
    });
    console.log(`✅ Listing: ${listing.title}`);
  }

  // ── Platform Settings ──────────────────────────────────
  const settings = [
    { key: 'platform_name', value: 'NaijaRent' },
    { key: 'platform_email', value: 'support@naijarent.com' },
    { key: 'min_listing_price', value: '50000' },
    { key: 'max_listing_images', value: '20' },
    { key: 'free_plan_max_listings', value: '3' },
    { key: 'basic_plan_price', value: '5000' },
    { key: 'pro_plan_price', value: '15000' },
  ];

  for (const s of settings) {
    await prisma.platformSetting.upsert({
      where: { key: s.key },
      update: { value: s.value },
      create: s,
    });
  }
  console.log('✅ Platform settings seeded');

  console.log('\n🎉 Seeding complete!\n');
  console.log('Demo accounts:');
  console.log('  Admin:    admin@naijarent.com / Admin@NaijaRent2024!');
  console.log('  Landlord: landlord@demo.com / Landlord@123');
  console.log('  Tenant:   tenant@demo.com / Tenant@123');
}

main()
  .catch(console.error)
  .finally(async () => {
    await prisma.$disconnect();
  });
