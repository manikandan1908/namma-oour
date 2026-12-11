import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'chat_screen.dart';

const List<String> kAvailableLocations = [
  'All Locations',
  'T. Nagar, Chennai',
  'Adyar, Chennai',
  'Velachery, Chennai',
  'RS Puram, Coimbatore',
  'Anna Nagar, Madurai',
  'Fairlands, Salem',
  'Thillai Nagar, Trichy',
];

class WorkerReview {
  final String user;
  final String location;
  final double rating;
  final String comment;

  const WorkerReview({
    required this.user,
    required this.location,
    required this.rating,
    required this.comment,
  });
}

class WorkerProfile {
  final int id;
  final String name;
  final String trade;
  final double rating;
  final int reviewsCount;
  final String location;
  final String distance;
  final String experience;
  final String jobsDone;
  final String rate;
  final bool available;
  final String phone;
  final Color color;
  final String about;
  final List<String> services;
  final List<WorkerReview> reviews;

  const WorkerProfile({
    required this.id,
    required this.name,
    required this.trade,
    required this.rating,
    required this.reviewsCount,
    required this.location,
    required this.distance,
    required this.experience,
    required this.jobsDone,
    required this.rate,
    required this.available,
    required this.phone,
    required this.color,
    required this.about,
    required this.services,
    required this.reviews,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'W';
  }
}

class WorkerBooking {
  final String id;
  final WorkerProfile worker;
  final String issue;
  final String date;
  final String slot;
  final String address;
  final String phone;

  const WorkerBooking({
    required this.id,
    required this.worker,
    required this.issue,
    required this.date,
    required this.slot,
    required this.address,
    required this.phone,
  });
}

const List<WorkerProfile> kWorkersList = [
  WorkerProfile(
    id: 1,
    name: 'Karthik Raja',
    trade: 'Electrician',
    rating: 4.9,
    reviewsCount: 128,
    location: 'T. Nagar, Chennai',
    distance: '1.2 km',
    experience: '8 yrs',
    jobsDone: '340+',
    rate: '₹250 / visit',
    available: true,
    phone: '+91 98401 22310',
    color: Color(0xFF1955D1),
    about:
        'Licensed domestic and commercial electrician specializing in house wiring, MCB panel fixes, inverter installation, and ceiling fan/AC power points.',
    services: [
      'House Wiring',
      'MCB & Fuse Repair',
      'Fan & Light Fitting',
      'Inverter Setup',
      'Switchboard Repair',
    ],
    reviews: [
      WorkerReview(
        user: 'Arun Prasad',
        location: 'T. Nagar, Chennai',
        rating: 5.0,
        comment: 'Fixed our main MCB trip within 20 minutes. Very polite and clean work.',
      ),
      WorkerReview(
        user: 'Divya S',
        location: 'Adyar, Chennai',
        rating: 4.8,
        comment: 'Installed 3 fans and LED lights neatly. Reasonable charges.',
      ),
    ],
  ),
  WorkerProfile(
    id: 2,
    name: 'Murugan S',
    trade: 'Plumber',
    rating: 4.8,
    reviewsCount: 96,
    location: 'Adyar, Chennai',
    distance: '1.8 km',
    experience: '10 yrs',
    jobsDone: '410+',
    rate: '₹200 / visit',
    available: true,
    phone: '+91 98402 44190',
    color: Color(0xFF16A34A),
    about:
        'Experienced master plumber handling bathroom fittings, concealed pipe leak detection, motor & sump installation, and kitchen sink blockages.',
    services: [
      'Pipe Leak Repair',
      'Tap & Mixer Fitting',
      'Motor & Tank Setup',
      'Drain Unclogging',
      'Bathroom Fittings',
    ],
    reviews: [
      WorkerReview(
        user: 'Suresh Velan',
        location: 'Adyar, Chennai',
        rating: 5.0,
        comment: 'Quickly detected the concealed bathroom leak and fixed it cleanly.',
      ),
      WorkerReview(
        user: 'Meenakshi R',
        location: 'Velachery, Chennai',
        rating: 4.7,
        comment: 'On time and replaced the kitchen sink mixer properly.',
      ),
    ],
  ),
  WorkerProfile(
    id: 3,
    name: 'Senthil Kumar',
    trade: 'Electrician',
    rating: 4.7,
    reviewsCount: 74,
    location: 'RS Puram, Coimbatore',
    distance: '2.1 km',
    experience: '6 yrs',
    jobsDone: '215+',
    rate: '₹220 / visit',
    available: true,
    phone: '+91 97890 11245',
    color: Color(0xFFEA580C),
    about:
        'Quick-response residential electrician for short-circuit troubleshooting, earthing checks, geyser wiring, and smart home switches.',
    services: [
      'Short Circuit Fix',
      'Earthing & Safety',
      'Geyser Wiring',
      'Smart Switches',
    ],
    reviews: [
      WorkerReview(
        user: 'Praveen K',
        location: 'RS Puram, Coimbatore',
        rating: 4.8,
        comment: 'Very knowledgeable about earthing issues and solved voltage fluctuation.',
      ),
    ],
  ),
  WorkerProfile(
    id: 4,
    name: 'Aravindhan P',
    trade: 'Plumber',
    rating: 4.6,
    reviewsCount: 62,
    location: 'Velachery, Chennai',
    distance: '2.5 km',
    experience: '7 yrs',
    jobsDone: '190+',
    rate: '₹230 / visit',
    available: false,
    phone: '+91 99405 67812',
    color: Color(0xFF2563EB),
    about:
        'Specialist in overhead water tank cleaning, pressure pump installation, toilet flush repair, and RO water line connections.',
    services: [
      'Water Tank Setup',
      'Flush Tank Repair',
      'Pressure Pump',
      'RO Line Plumbing',
    ],
    reviews: [
      WorkerReview(
        user: 'Lakshmi N',
        location: 'Velachery, Chennai',
        rating: 4.6,
        comment: 'Did a thorough job installing our booster pump.',
      ),
    ],
  ),
  WorkerProfile(
    id: 5,
    name: 'Vignesh M',
    trade: 'AC Mechanic',
    rating: 4.9,
    reviewsCount: 112,
    location: 'Anna Nagar, Madurai',
    distance: '1.4 km',
    experience: '9 yrs',
    jobsDone: '380+',
    rate: '₹350 / visit',
    available: true,
    phone: '+91 96770 88921',
    color: Color(0xFF0D9488),
    about:
        'Split & window AC jet-wash servicing, gas refilling, PCB repair, and cooling performance diagnostics.',
    services: ['AC Jet Service', 'Gas Refill', 'AC Installation', 'PCB Repair'],
    reviews: [
      WorkerReview(
        user: 'Harish B',
        location: 'Anna Nagar, Madurai',
        rating: 5.0,
        comment: 'Cooling is like brand new after foam jet cleaning.',
      ),
    ],
  ),
  WorkerProfile(
    id: 6,
    name: 'Prakash V',
    trade: 'Carpenter',
    rating: 4.8,
    reviewsCount: 53,
    location: 'Fairlands, Salem',
    distance: '1.9 km',
    experience: '11 yrs',
    jobsDone: '270+',
    rate: '₹300 / visit',
    available: true,
    phone: '+91 94431 55209',
    color: Color(0xFFD97706),
    about:
        'Custom wood repairs, modular kitchen hinges, door lock alignment, wardrobe sliding tracks, and furniture assembly.',
    services: [
      'Door & Lock Repair',
      'Cupboard Hinges',
      'Furniture Assembly',
      'Sliding Channels',
    ],
    reviews: [
      WorkerReview(
        user: 'Anitha M',
        location: 'Fairlands, Salem',
        rating: 4.8,
        comment: 'Fixed all our jammed wardrobe sliders cleanly.',
      ),
    ],
  ),
  WorkerProfile(
    id: 7,
    name: 'Bala Krishnan',
    trade: 'Plumber',
    rating: 4.9,
    reviewsCount: 84,
    location: 'Thillai Nagar, Trichy',
    distance: '1.0 km',
    experience: '12 yrs',
    jobsDone: '460+',
    rate: '₹200 / visit',
    available: true,
    phone: '+91 98424 33108',
    color: Color(0xFF1955D1),
    about:
        'Reliable 24/7 emergency plumbing repairs, PVC/CPVC pipe joints, borewell motor connections, and solar water heater piping.',
    services: [
      'Emergency Leak Fix',
      'CPVC Piping',
      'Solar Heater Pipe',
      'Borewell Connection',
    ],
    reviews: [
      WorkerReview(
        user: 'Karthikeyan R',
        location: 'Thillai Nagar, Trichy',
        rating: 5.0,
        comment: 'Came on short notice and fixed a burst pipe immediately.',
      ),
    ],
  ),
];

IconData tradeIcon(String trade) {
  switch (trade) {
    case 'Electrician':
      return Icons.bolt;
    case 'Plumber':
      return Icons.plumbing;
    case 'Carpenter':
      return Icons.handyman;
    case 'AC Mechanic':
      return Icons.ac_unit;
    default:
      return Icons.build;
  }
}

void showLocationSelectorSheet(
  BuildContext context, {
  required String currentLocation,
  required ValueChanged<String> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(FontAwesomeIcons.locationDot, color: Color(0xFF1955D1), size: 18),
                    SizedBox(width: 8),
                    Text('Select Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const Divider(),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: kAvailableLocations.length,
                itemBuilder: (context, index) {
                  final loc = kAvailableLocations[index];
                  final isSelected = loc == currentLocation;
                  final count = loc == 'All Locations'
                      ? kWorkersList.length
                      : kWorkersList.where((w) => w.location == loc).length;
                  return ListTile(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    tileColor: isSelected ? const Color(0xFFEFF6FF) : null,
                    leading: Icon(
                      FontAwesomeIcons.locationDot,
                      size: 16,
                      color: isSelected ? const Color(0xFF1955D1) : const Color(0xFF64748B),
                    ),
                    title: Text(
                      loc,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text('$count workers available'),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Color(0xFF1955D1))
                        : const Icon(Icons.circle_outlined, color: Color(0xFFCBD5E1)),
                    onTap: () {
                      onSelected(loc);
                      Navigator.pop(ctx);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

class WorkersScreen extends StatefulWidget {
  final String selectedLocation;
  final ValueChanged<String> onLocationChanged;

  const WorkersScreen({
    super.key,
    required this.selectedLocation,
    required this.onLocationChanged,
  });

  @override
  State<WorkersScreen> createState() => _WorkersScreenState();
}

class _WorkersScreenState extends State<WorkersScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final List<WorkerBooking> _bookings = [];

  static const List<String> _categories = [
    'All',
    'Electrician',
    'Plumber',
    'Carpenter',
    'AC Mechanic',
  ];

  void _openBookingSheet(WorkerProfile worker) {
    final issueCtrl = TextEditingController();
    final addressCtrl = TextEditingController(
      text: widget.selectedLocation != 'All Locations' ? widget.selectedLocation : worker.location,
    );
    final phoneCtrl = TextEditingController(text: '+91 98765 43210');
    String selectedSlot = '09:00 AM - 11:00 AM';
    const slots = [
      '09:00 AM - 11:00 AM',
      '11:00 AM - 01:00 PM',
      '02:00 PM - 04:00 PM',
      '04:00 PM - 06:00 PM',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Book Worker',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: worker.color.withOpacity(0.15),
                            child: Text(
                              worker.initials,
                              style: TextStyle(color: worker.color, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(worker.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text(
                                  '${worker.trade} • ${worker.location} • ${worker.rate}',
                                  style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: issueCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Work / Problem Description',
                        hintText: 'e.g., Fan repair, tap leakage...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Preferred Time Slot', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: slots.map((slot) {
                        final active = slot == selectedSlot;
                        return ChoiceChip(
                          label: Text(slot, style: const TextStyle(fontSize: 12)),
                          selected: active,
                          onSelected: (_) => setModalState(() => selectedSlot = slot),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: addressCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Your Service Location',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Contact Phone',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          final bookingId = 'NO-${1000 + (_bookings.length * 137) % 9000}';
                          setState(() {
                            _bookings.insert(
                              0,
                              WorkerBooking(
                                id: bookingId,
                                worker: worker,
                                issue: issueCtrl.text.trim().isEmpty
                                    ? '${worker.trade} service'
                                    : issueCtrl.text.trim(),
                                date: 'Today',
                                slot: selectedSlot,
                                address: addressCtrl.text.trim().isEmpty
                                    ? worker.location
                                    : addressCtrl.text.trim(),
                                phone: phoneCtrl.text.trim(),
                              ),
                            );
                          });
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Booked ${worker.name} (#$bookingId)!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1955D1),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Confirm Booking', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openMyBookingsSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('My Bookings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                    ],
                  ),
                  const Divider(),
                  if (_bookings.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Text('No bookings yet. Tap Book Now on any worker!'),
                    )
                  else
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: _bookings.length,
                        itemBuilder: (context, idx) {
                          final b = _bookings[idx];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              title: Text('${b.worker.name} (${b.worker.trade})', style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('#${b.id} • ${b.issue}\n${b.date} • ${b.slot}\n${b.address}'),
                              isThreeLine: true,
                              trailing: TextButton(
                                onPressed: () {
                                  setState(() => _bookings.removeAt(idx));
                                  setModalState(() {});
                                },
                                child: const Text('Cancel', style: TextStyle(color: Color(0xFFEF3D56))),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = kWorkersList.where((w) {
      final matchLoc = widget.selectedLocation == 'All Locations' || w.location == widget.selectedLocation;
      final matchCat = _selectedCategory == 'All' || w.trade == _selectedCategory;
      final q = _searchQuery.toLowerCase().trim();
      final matchQ = q.isEmpty ||
          w.name.toLowerCase().contains(q) ||
          w.trade.toLowerCase().contains(q) ||
          w.location.toLowerCase().contains(q);
      return matchLoc && matchCat && matchQ;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs & Workers'),
        actions: [
          InkWell(
            onTap: () => showLocationSelectorSheet(
              context,
              currentLocation: widget.selectedLocation,
              onSelected: widget.onLocationChanged,
            ),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Row(
                children: [
                  const Icon(FontAwesomeIcons.locationDot, size: 12, color: Color(0xFF1955D1)),
                  const SizedBox(width: 4),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 110),
                    child: Text(
                      widget.selectedLocation,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF1955D1), fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: _openMyBookingsSheet,
            icon: Badge(
              label: Text('${_bookings.length}'),
              child: const Icon(FontAwesomeIcons.calendarCheck, size: 18, color: Color(0xFFEF3D56)),
            ),
            tooltip: 'My Bookings',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search electrician, plumber, name or area...',
                    prefixIcon: const Icon(FontAwesomeIcons.magnifyingGlass, size: 16),
                    filled: true,
                    fillColor: const Color(0xFFF1F5F9),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final active = cat == _selectedCategory;
                      return ChoiceChip(
                        label: Text(cat),
                        selected: active,
                        selectedColor: const Color(0xFF1955D1),
                        labelStyle: TextStyle(
                          color: active ? Colors.white : const Color(0xFF475569),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        onSelected: (_) => setState(() => _selectedCategory = cat),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_off_outlined, size: 40, color: Color(0xFF94A3B8)),
                        const SizedBox(height: 10),
                        Text('No workers found in ${widget.selectedLocation}'),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => widget.onLocationChanged('All Locations'),
                          child: const Text('Show All Locations'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final w = filtered[index];
                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => WorkerDetailScreen(
                                        worker: w,
                                        onBook: () => _openBookingSheet(w),
                                      ),
                                    ),
                                  );
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 26,
                                      backgroundColor: w.color.withOpacity(0.14),
                                      child: Text(
                                        w.initials,
                                        style: TextStyle(color: w.color, fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  w.name,
                                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFFEF3C7),
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.star, size: 13, color: Color(0xFFB45309)),
                                                    const SizedBox(width: 3),
                                                    Text(
                                                      '${w.rating} (${w.reviewsCount})',
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.bold,
                                                        color: Color(0xFFB45309),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFEFF6FF),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Icon(tradeIcon(w.trade), size: 11, color: const Color(0xFF1955D1)),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      w.trade,
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xFF1955D1),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                '${w.experience} exp • ${w.rate}',
                                                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(FontAwesomeIcons.locationDot, size: 12, color: Color(0xFF1955D1)),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    '${w.location} (${w.distance})',
                                                    style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                w.available ? 'Available' : 'Busy',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: w.available ? const Color(0xFF059669) : const Color(0xFFD97706),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => WorkerDetailScreen(
                                              worker: w,
                                              onBook: () => _openBookingSheet(w),
                                            ),
                                          ),
                                        );
                                      },
                                      icon: const Icon(FontAwesomeIcons.eye, size: 14),
                                      label: const Text('View Details'),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () => _openBookingSheet(w),
                                      icon: const Icon(FontAwesomeIcons.calendarCheck, size: 14),
                                      label: const Text('Book Now'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1955D1),
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class WorkerDetailScreen extends StatelessWidget {
  final WorkerProfile worker;
  final VoidCallback onBook;

  const WorkerDetailScreen({
    super.key,
    required this.worker,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Worker Details'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, size: 14, color: Color(0xFFB45309)),
                const SizedBox(width: 4),
                Text(
                  '${worker.rating} (${worker.reviewsCount})',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1955D1), Color(0xFF3B82F6)],
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: Colors.white,
                  child: Text(
                    worker.initials,
                    style: TextStyle(color: worker.color, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        worker.name,
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${worker.trade} • ${worker.available ? "Available Today" : "Next Slot Tomorrow"}',
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${worker.location} (${worker.distance} away)',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _statCol(worker.experience, 'Experience'),
                        _statCol(worker.jobsDone, 'Jobs Done'),
                        _statCol(worker.rate, 'Visit Charge'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('About & Contact', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(worker.about, style: const TextStyle(color: Color(0xFF475569), height: 1.4)),
                const SizedBox(height: 8),
                Text('Phone: ${worker.phone}', style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                const Text('Services Offered', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: worker.services
                      .map((s) => Chip(label: Text(s, style: const TextStyle(fontSize: 12))))
                      .toList(),
                ),
                const SizedBox(height: 16),
                Text('Customer Reviews (${worker.reviewsCount})',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...worker.reviews.map(
                  (r) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text('${r.user} • ${r.location}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      subtitle: Text(r.comment),
                      trailing: Text('★ ${r.rating}', style: const TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          userName: worker.name,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(FontAwesomeIcons.message, size: 15),
                  label: const Text('Message'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onBook,
                  icon: const Icon(FontAwesomeIcons.calendarCheck, size: 15),
                  label: const Text('Book Now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1955D1),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCol(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
      ],
    );
  }
}
