/// Nigerian-specific constants: states, apartment types, amenities, fees
class NigerianConstants {
  NigerianConstants._();

  /// All 36 states + FCT
  static const List<String> states = [
    'Abia', 'Adamawa', 'Akwa Ibom', 'Anambra', 'Bauchi', 'Bayelsa',
    'Benue', 'Borno', 'Cross River', 'Delta', 'Ebonyi', 'Edo',
    'Ekiti', 'Enugu', 'FCT - Abuja', 'Gombe', 'Imo', 'Jigawa',
    'Kaduna', 'Kano', 'Katsina', 'Kebbi', 'Kogi', 'Kwara',
    'Lagos', 'Nasarawa', 'Niger', 'Ogun', 'Ondo', 'Osun',
    'Oyo', 'Plateau', 'Rivers', 'Sokoto', 'Taraba', 'Yobe', 'Zamfara',
  ];

  /// Major LGAs per state (top states — expandable)
  static const Map<String, List<String>> lgasByState = {
    'Lagos': [
      'Agege', 'Ajeromi-Ifelodun', 'Alimosho', 'Amuwo-Odofin', 'Apapa',
      'Badagry', 'Epe', 'Eti-Osa', 'Ibeju-Lekki', 'Ifako-Ijaiye',
      'Ikeja', 'Ikorodu', 'Kosofe', 'Lagos Island', 'Lagos Mainland',
      'Mushin', 'Ojo', 'Oshodi-Isolo', 'Shomolu', 'Surulere',
    ],
    'FCT - Abuja': [
      'Abaji', 'Abuja Municipal', 'Bwari', 'Gwagwalada', 'Kuje', 'Kwali',
    ],
    'Rivers': [
      'Abua/Odual', 'Ahoada East', 'Ahoada West', 'Akuku Toru', 'Andoni',
      'Asari-Toru', 'Bonny', 'Degema', 'Eleme', 'Emohua', 'Etche',
      'Gokana', 'Ikwerre', 'Khana', 'Obio/Akpor', 'Ogba/Egbema/Ndoni',
      'Ogu/Bolo', 'Okrika', 'Omuma', 'Opobo/Nkoro', 'Oyigbo',
      'Port Harcourt', 'Tai',
    ],
    'Oyo': [
      'Afijio', 'Akinyele', 'Atiba', 'Atisbo', 'Egbeda', 'Ibadan North',
      'Ibadan North-East', 'Ibadan North-West', 'Ibadan South-East',
      'Ibadan South-West', 'Ibarapa Central', 'Ibarapa East', 'Ibarapa North',
      'Ido', 'Irepo', 'Iseyin', 'Itesiwaju', 'Iwajowa', 'Kajola',
      'Lagelu', 'Ogbomoso North', 'Ogbomoso South', 'Ogo Oluwa', 'Oluyole',
      'Ona Ara', 'Orelope', 'Ori Ire', 'Oyo East', 'Oyo West',
      'Saki East', 'Saki West', 'Surulere',
    ],
    'Kano': [
      'Ajingi', 'Albasu', 'Bagwai', 'Bebeji', 'Bichi', 'Bunkure',
      'Dala', 'Dambatta', 'Dawakin Kudu', 'Dawakin Tofa', 'Doguwa',
      'Fagge', 'Gabasawa', 'Garko', 'Garun Mallam', 'Gaya', 'Gezawa',
      'Gwale', 'Gwarzo', 'Kabo', 'Kano Municipal', 'Karaye', 'Kibiya',
      'Kiru', 'Kumbotso', 'Kunchi', 'Kura', 'Madobi', 'Makoda',
      'Minjibir', 'Nassarawa', 'Rano', 'Rimin Gado', 'Rogo',
      'Shanono', 'Sumaila', 'Takai', 'Tarauni', 'Tofa',
      'Tsanyawa', 'Tudun Wada', 'Ungogo', 'Warawa', 'Wudil',
    ],
    'Kaduna': [
      'Birnin Gwari', 'Chikun', 'Giwa', 'Igabi', 'Ikara', 'Jaba',
      'Jema\'a', 'Kachia', 'Kaduna North', 'Kaduna South', 'Kagarko',
      'Kajuru', 'Kaura', 'Kauru', 'Kubau', 'Kudan', 'Lere',
      'Makarfi', 'Sabon Gari', 'Sanga', 'Soba', 'Zangon Kataf', 'Zaria',
    ],
    'Anambra': [
      'Aguata', 'Anambra East', 'Anambra West', 'Anaocha', 'Awka North',
      'Awka South', 'Ayamelum', 'Dunukofia', 'Ekwusigo', 'Idemili North',
      'Idemili South', 'Ihiala', 'Njikoka', 'Nnewi North', 'Nnewi South',
      'Ogbaru', 'Onitsha North', 'Onitsha South', 'Orumba North',
      'Orumba South', 'Oyi',
    ],
    'Enugu': [
      'Aninri', 'Awgu', 'Enugu East', 'Enugu North', 'Enugu South',
      'Ezeagu', 'Igbo Etiti', 'Igbo Eze North', 'Igbo Eze South',
      'Isi Uzo', 'Nkanu East', 'Nkanu West', 'Nsukka', 'Oji River',
      'Udenu', 'Udi', 'Uzo-Uwani',
    ],
    'Delta': [
      'Aniocha North', 'Aniocha South', 'Bomadi', 'Burutu', 'Ethiope East',
      'Ethiope West', 'Ika North East', 'Ika South', 'Isoko North',
      'Isoko South', 'Ndokwa East', 'Ndokwa West', 'Okpe', 'Oshimili North',
      'Oshimili South', 'Patani', 'Sapele', 'Udu', 'Ughelli North',
      'Ughelli South', 'Ukwuani', 'Uvwie', 'Warri North', 'Warri South',
      'Warri South West',
    ],
    'Edo': [
      'Akoko-Edo', 'Egor', 'Esan Central', 'Esan North-East',
      'Esan South-East', 'Esan West', 'Etsako Central', 'Etsako East',
      'Etsako West', 'Igueben', 'Ikpoba-Okha', 'Oredo', 'Orhionmwon',
      'Ovia North-East', 'Ovia South-West', 'Owan East', 'Owan West',
      'Uhunmwonde',
    ],
  };

  /// Nigerian apartment types
  static const List<String> apartmentTypes = [
    'Self-Contained',
    'Mini Flat',
    'Room & Parlour',
    '1 Bedroom Flat',
    '2 Bedroom Flat',
    '3 Bedroom Flat',
    '4 Bedroom Flat',
    'Duplex',
    'Semi-Detached Duplex',
    'Detached Duplex',
    'Terrace',
    'Bungalow',
    'Penthouse',
    'Boys Quarter (BQ)',
    'Studio Apartment',
    'Maisonette',
  ];

  /// Standard Nigerian rental fee types
  static const List<String> feeTypes = [
    'Annual Rent',
    'Agency Fee',
    'Caution/Security Deposit',
    'Agreement Fee',
    'Service Charge',
    'Commission',
  ];

  /// Standard Nigerian amenities
  static const List<String> amenities = [
    'NEPA / PHCN Light',
    'Generator / Inverter',
    'Prepaid Meter',
    'Water Supply',
    'Borehole',
    'Water Tank',
    'Security Guard',
    'CCTV',
    'Gated Estate',
    'Perimeter Fence',
    'Parking Space',
    'Garage',
    'Gym',
    'Swimming Pool',
    'Balcony',
    'POP Ceiling',
    'Tiled Floor',
    'Wardrobes',
    'Kitchen Cabinets',
    'Water Heater',
    'Air Conditioning',
    'Ensuite Rooms',
    'Guest Toilet',
    'Store Room',
    'Boys Quarter (BQ)',
    'Garden',
    'Playground',
    'Elevator / Lift',
    'Internet / WiFi',
    'Satellite TV / DSTV',
    'Intercom',
    'Fire Alarm',
    'Smart Home Features',
    'Solar Panel',
    'Laundry Area',
    'Drying Area',
  ];

  /// Popular Nigerian neighbourhoods
  static const Map<String, List<String>> popularNeighbourhoods = {
    'Lagos': [
      'Lekki Phase 1', 'Lekki Phase 2', 'Chevron', 'Ikate', 'Ajah',
      'Victoria Island', 'Ikoyi', 'Banana Island', 'Surulere', 'Yaba',
      'Gbagada', 'Magodo', 'Ikeja GRA', 'Maryland', 'Ogba',
      'Omole', 'Ojodu', 'Berger', 'Ilupeju', 'Ogudu',
      'Sangotedo', 'Abraham Adesanya', 'Osapa London', 'Agungi',
    ],
    'FCT - Abuja': [
      'Maitama', 'Asokoro', 'Wuse', 'Wuse 2', 'Garki', 'Garki 2',
      'Jabi', 'Utako', 'Gwarinpa', 'Kubwa', 'Lugbe', 'Lokogoma',
      'Kado', 'Life Camp', 'Katampe', 'Durumi', 'Gudu', 'Apo',
    ],
    'Rivers': [
      'Port Harcourt GRA', 'Old GRA', 'New GRA', 'Peter Odili Road',
      'Ada George', 'Rukpokwu', 'Eliozu', 'Trans Amadi', 'D-Line',
      'Woji', 'Rumuokwurushi', 'Rumuigbo',
    ],
  };

  /// Valid Nigerian ID types
  static const List<String> idTypes = [
    'National Identity Number (NIN)',
    "Voter's Card",
    'International Passport',
    "Driver's Licence",
  ];

  /// Payment frequency options
  static const List<String> paymentFrequencies = [
    'Yearly',
    'Monthly',
    'Quarterly',
    'Bi-Annual',
  ];

  /// Format Naira amount
  static String formatNaira(num amount) {
    if (amount >= 1000000) {
      final millions = amount / 1000000;
      return '₦${millions.toStringAsFixed(millions.truncateToDouble() == millions ? 0 : 1)}M';
    } else if (amount >= 1000) {
      final thousands = amount / 1000;
      return '₦${thousands.toStringAsFixed(thousands.truncateToDouble() == thousands ? 0 : 1)}K';
    }
    return '₦${amount.toStringAsFixed(0)}';
  }

  /// Format full Naira amount with commas
  static String formatNairaFull(num amount) {
    final str = amount.toStringAsFixed(0);
    final result = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        result.write(',');
      }
      result.write(str[i]);
    }
    return '₦$result';
  }
}
