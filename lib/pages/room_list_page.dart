import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class _HotelRoom {
  final String name;
  final String type;
  final int price;
  final String imagePath;
  final String shortDescription;
  final String detailedDescription;
  final String roomSize;
  final String bedType;
  final List<String> facilities;
  bool isExpanded = false;

  _HotelRoom({
    required this.name,
    required this.type,
    required this.price,
    required this.imagePath,
    required this.shortDescription,
    required this.detailedDescription,
    required this.roomSize,
    required this.bedType,
    required this.facilities,
  });
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  // Slider state (Max price in RM)
  double _maxPrice = 1300;

  // Radio Button state (Room type filter)
  String _selectedRoomType = 'All';
  final List<String> _roomTypes = ['All', 'Deluxe', 'Premium', 'Suite'];

  // Checkbox state (Additional facilities)
  final Map<String, bool> _selectedFacilities = {
    'Wi-Fi': true,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  // Room data inspired by Kuching Waterfront rates
  late final List<_HotelRoom> _rooms;

  @override
  void initState() {
    super.initState();
    _rooms = [
      _HotelRoom(
        name: 'Deluxe City View',
        type: 'Deluxe',
        price: 430,
        imagePath: 'assets/images/deluxe_city.png',
        shortDescription: 'Modern comfort overlooking Kuching city skyline.',
        detailedDescription: 'Thoughtfully designed with warm timber finishes, a work desk, rain shower, and floor-to-ceiling windows facing the historic city center.',
        roomSize: '34 sqm',
        bedType: '1 King Bed',
        facilities: ['Wi-Fi', 'Parking', 'Swimming Pool'],
      ),
      _HotelRoom(
        name: 'Premium River View',
        type: 'Premium',
        price: 460,
        imagePath: 'assets/images/premium_river.png',
        shortDescription: 'Scenic room facing the iconic Sarawak River.',
        detailedDescription: 'Wake up to golden riverfront views with plush bedding, complimentary coffee & tea bar and relaxing lounge seating by the window.',
        roomSize: '38 sqm',
        bedType: '1 King or 2 Twin Beds',
        facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      ),
      _HotelRoom(
        name: 'Club Riverfront Twin',
        type: 'Premium',
        price: 730,
        imagePath: 'assets/images/club_riverfront.png',
        shortDescription: 'Elevated waterfront stay with Club Lounge access.',
        detailedDescription: 'Located on upper floors with panoramic Kuching Waterfront views, complimentary evening refreshments, priority check-in and buffet breakfast.',
        roomSize: '44 sqm',
        bedType: '2 Queen Beds',
        facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      ),
      _HotelRoom(
        name: 'SideRiver Suite',
        type: 'Suite',
        price: 1240,
        imagePath: 'assets/images/sideriver_suite.png',
        shortDescription: 'Signature luxury suite with private living area.',
        detailedDescription: 'Our flagship waterfront suite featuring a separate living room, marble soaking tub, private balcony, complimentary breakfast and VIP concierge service.',
        roomSize: '78 sqm',
        bedType: '1 Super King Bed',
        facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      ),
    ];
  }

  List<_HotelRoom> get _filteredRooms {
    final activeFacilities = _selectedFacilities.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    return _rooms.where((room) {
      final matchesPrice = room.price <= _maxPrice;
      final matchesType =
          _selectedRoomType == 'All' || room.type == _selectedRoomType;
      final matchesFacilities = activeFacilities.every(
        (facility) => room.facilities.contains(facility),
      );
      return matchesPrice && matchesType && matchesFacilities;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleRooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Available Rooms',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filters Card (Slider + Radio Buttons + Checkboxes)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. SLIDER: Price Preference
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Max Price Preference',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(15, 76, 92, 0.10),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Up to RM ${_maxPrice.round()}',
                            style: const TextStyle(
                              color: AppTheme.primaryTeal,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      key: const Key('price_slider'),
                      value: _maxPrice,
                      min: 400,
                      max: 1300,
                      divisions: 9,
                      activeColor: AppTheme.primaryTeal,
                      thumbColor: AppTheme.accentGold,
                      label: 'RM ${_maxPrice.round()}',
                      onChanged: (value) {
                        setState(() {
                          _maxPrice = value;
                        });
                      },
                    ),
                    const Divider(height: 20),

                    // 2. RADIO BUTTONS: Room Type
                    const Text(
                      'Room Type',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    RadioGroup<String>(
                      groupValue: _selectedRoomType,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedRoomType = value;
                          });
                        }
                      },
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 0,
                        children: _roomTypes.map((type) {
                          return SizedBox(
                            width: 145,
                            child: RadioListTile<String>(
                              key: Key('room_type_${type.toLowerCase()}_radio'),
                              title: Text(
                                type,
                                style: const TextStyle(fontSize: 14),
                              ),
                              value: type,
                              activeColor: AppTheme.primaryTeal,
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const Divider(height: 20),

                    // 3. CHECKBOXES: Additional Facilities
                    const Text(
                      'Additional Facilities',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      runSpacing: 0,
                      children: _selectedFacilities.keys.map((facility) {
                        return SizedBox(
                          width: 155,
                          child: CheckboxListTile(
                            key: Key(
                              'facility_${facility.toLowerCase().replaceAll(' ', '_')}_checkbox',
                            ),
                            title: Text(
                              facility,
                              style: const TextStyle(fontSize: 13),
                            ),
                            value: _selectedFacilities[facility],
                            activeColor: AppTheme.primaryTeal,
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            onChanged: (checked) {
                              setState(() {
                                _selectedFacilities[facility] =
                                    checked ?? false;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Room Results Heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Rooms (${visibleRooms.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                const Text(
                  'Tap a room to expand details',
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 4. EXPANSION PANELS: Room List & Extra Details
            if (visibleRooms.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.search_off,
                          size: 40,
                          color: AppTheme.textMuted,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'No rooms match your current filters.',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _maxPrice = 1300;
                              _selectedRoomType = 'All';
                              _selectedFacilities.updateAll(
                                (key, value) => false,
                              );
                            });
                          },
                          child: const Text(
                            'Reset Filters',
                            style: TextStyle(color: AppTheme.primaryTeal),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              ExpansionPanelList(
                elevation: 2,
                expandedHeaderPadding: const EdgeInsets.symmetric(vertical: 4),
                expansionCallback: (index, isExpanded) {
                  setState(() {
                    visibleRooms[index].isExpanded = isExpanded;
                  });
                },
                children: visibleRooms.map((room) {
                  return ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: room.isExpanded,
                    headerBuilder: (context, isExpanded) {
                      return Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                width: 82,
                                height: 72,
                                child: Image.asset(
                                  room.imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: AppTheme.primaryTeal,
                                      child: const Icon(
                                        Icons.hotel,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    room.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    room.shortDescription,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 6,
                                    runSpacing: 4,
                                    children: [
                                      Text(
                                        'RM ${room.price}',
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryTeal,
                                        ),
                                      ),
                                      const Text(
                                        '/ night',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.textMuted,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(
                                            200,
                                            157,
                                            84,
                                            0.18,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          room.type,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: AppTheme.primaryTeal,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          Text(
                            room.detailedDescription,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppTheme.textDark,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(
                                Icons.square_foot,
                                size: 16,
                                color: AppTheme.accentGold,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                room.roomSize,
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(width: 16),
                              const Icon(
                                Icons.bed_outlined,
                                size: 16,
                                color: AppTheme.accentGold,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                room.bedType,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: room.facilities.map((facility) {
                              return Chip(
                                label: Text(
                                  facility,
                                  style: const TextStyle(fontSize: 11),
                                ),
                                backgroundColor: AppTheme.backgroundLight,
                                visualDensity: VisualDensity.compact,
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Selected ${room.name} (RM ${room.price}/night)',
                                  ),
                                  backgroundColor: AppTheme.primaryTeal,
                                ),
                              );
                            },
                            child: const Text('Select Room'),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: AppTheme.primaryTeal,
        unselectedItemColor: AppTheme.textMuted,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.king_bed_outlined),
            activeIcon: Icon(Icons.king_bed),
            label: 'Rooms',
          ),
        ],
      ),
    );
  }
}
