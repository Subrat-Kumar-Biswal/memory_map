import 'package:flutter/material.dart';
import 'package:memory_map/routes/app_routes.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = MapController();
  final TextEditingController searchController = TextEditingController();
  String selectedFilter = 'All';
  LatLng currentPosition = const LatLng(20.5937, 78.9629);

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }
  Future<void> searchPlace(String place) async {
    if (place.trim().isEmpty) return;

    try {
      FocusScope.of(context).unfocus();

      List<Location> locations = await locationFromAddress(place.trim());

      if (locations.isNotEmpty) {
        final location = locations.first;

        LatLng newPosition = LatLng(
          location.latitude,
          location.longitude,
        );

        setState(() {
          currentPosition = newPosition;
        });

        mapController.move(newPosition, 15);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Moved to ${place.trim()}'),
            duration: const Duration(seconds: 1),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location not found'),
        ),
      );
    }
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return;

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      currentPosition = LatLng(
        position.latitude,
        position.longitude,
      );
    });

    mapController.move(currentPosition, 15);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4EF),
      extendBody: true,
      body: Stack(
        children: [

          /// REAL FREE MAP
          Positioned.fill(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: currentPosition,
                initialZoom: 14,
              ),
              children: [

                TileLayer(
                  urlTemplate:
                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.memorymap.app',
                ),

                MarkerLayer(
                  markers: [
                    Marker(
                      point: currentPosition,
                      width: 50,
                      height: 50,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// TOP CONTENT
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),

                /// SEARCH + FILTER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 54,
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.search,
                                color: Colors.grey,
                                size: 22,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: TextField(
                                  controller: searchController,
                                  textInputAction: TextInputAction.search,
                                  onSubmitted: (value) {
                                    searchPlace(value);
                                  },
                                  decoration: const InputDecoration(
                                    hintText: "Search places, memories...",
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                        },
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.tune, size: 22),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// FILTER CHIPS
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        FilterChipWidget(
                          text: 'All',
                          selected: selectedFilter == 'All',
                          onTap: () {
                            setState(() {
                              selectedFilter = 'All';
                            });
                          },
                        ),
                        FilterChipWidget(
                          text: 'Travel',
                          selected: selectedFilter == 'Travel',
                          onTap: () {
                            setState(() {
                              selectedFilter = 'Travel';
                            });
                          },
                        ),
                        FilterChipWidget(
                          text: 'Family',
                          selected: selectedFilter == 'Family',
                          onTap: () {
                            setState(() {
                              selectedFilter = 'Family';
                            });
                          },
                        ),
                        FilterChipWidget(
                          text: 'Friends',
                          selected: selectedFilter == 'Friends',
                          onTap: () {
                            setState(() {
                              selectedFilter = 'Friends';
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),

          /// MAP PINS
          const MapPin(top: 250, left: 110, color: Color(0xFF7B52FF)),
          const MapPin(top: 520, left: 250, color: Color(0xFFFF5E8A)),
          const MapPin(top: 640, left: 290, color: Color(0xFFFF9A22)),

          /// MEMORY CARD
          Positioned(
            left: 18,
            right: 18,
            bottom: 105,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.memoryDetail);
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        'lib/assets/images/img.png',
                        width: 65,
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Sunset at Marina\nBeach',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            '12 May 2024 • Happy 😊',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3EDFF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Color(0xFF7B52FF),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipWidget extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback? onTap;

  const FilterChipWidget({
    super.key,
    required this.text,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF7B52FF) : Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class MapPin extends StatelessWidget {
  final double top;
  final double left;
  final Color color;

  const MapPin({
    super.key,
    required this.top,
    required this.left,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 12,
            ),
          ],
        ),
        child: const Icon(
          Icons.location_on,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}