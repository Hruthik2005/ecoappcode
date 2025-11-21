import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  final MapController _mapController = MapController();
  LatLng? _currentLocation;
  bool _isLoading = true;
  bool _showProjects = true;
  String _selectedFilter = "All";
  
  late AnimationController _pulseController;
  
  // Dark theme colors
  static const Color cDarkBg = Color(0xFF0A0E0D);
  static const Color cLimeAccent = Color(0xFFC8FF3D);
  static const Color cCardBg = Color(0xFF1A1F1E);
  static const Color cTextPrimary = Color(0xFFFFFFFF);
  static const Color cTextSecondary = Color(0xFFB0B0B0);
  static const Color cSuccessGreen = Color(0xFF66BB6A);
  static const Color cWarningNeon = Color(0xFFFFA726);
  
  // Sample project locations (India coastal areas)
  final List<Map<String, dynamic>> _projects = [
    {
      'name': 'Mangrove Zone Alpha',
      'location': const LatLng(19.0760, 72.8777), // Mumbai
      'type': 'Mangrove',
      'area': 12.5,
      'saplings': 5000,
      'status': 'Active',
      'color': cLimeAccent,
    },
    {
      'name': 'Sundarbans Restoration',
      'location': const LatLng(21.9497, 88.8831), // Sundarbans
      'type': 'Mangrove',
      'area': 25.0,
      'saplings': 12000,
      'status': 'Active',
      'color': cSuccessGreen,
    },
    {
      'name': 'Gulf of Kutch Seagrass',
      'location': const LatLng(22.3039, 70.7993), // Kutch
      'type': 'Seagrass',
      'area': 8.3,
      'saplings': 3500,
      'status': 'Active',
      'color': Color(0xFF4DA3DB),
    },
    {
      'name': 'Chilika Salt Marsh',
      'location': const LatLng(19.7166, 85.4586), // Chilika
      'type': 'Salt Marsh',
      'area': 15.2,
      'saplings': 7800,
      'status': 'Active',
      'color': cWarningNeon,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _requestPermissionsAndGetLocation();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _requestPermissionsAndGetLocation() async {
    final locationPermission = await Permission.location.request();
    
    if (locationPermission.isGranted) {
      await _getCurrentLocation();
    } else {
      setState(() => _isLoading = false);
      _showPermissionDeniedDialog();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isLoading = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });

      // Move map to current location
      _mapController.move(_currentLocation!, 13.0);
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Error getting location: $e');
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cCardBg,
        title: Text(
          'Location Permission Required',
          style: GoogleFonts.outfit(
            fontSize: 18,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Please enable location permission to view your current position on the map.',
          style: GoogleFonts.inter(fontSize: 14, color: cTextSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(color: cTextSecondary, fontWeight: FontWeight.w600),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text(
              'Open Settings',
              style: GoogleFonts.inter(color: cLimeAccent, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cDarkBg,
      body: Stack(
        children: [
          // Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(20.5937, 78.9629), // India center
              initialZoom: 5.0,
              minZoom: 3.0,
              maxZoom: 18.0,
              onTap: (tapPosition, point) {
                debugPrint('Tapped on: ${point.latitude}, ${point.longitude}');
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                userAgentPackageName: 'org.ecosync.bluecarbon',
              ),
              
              // Project markers
              if (_showProjects)
                MarkerLayer(
                  markers: _getFilteredProjects().map((project) {
                    return Marker(
                      point: project['location'] as LatLng,
                      width: 120,
                      height: 80,
                      child: GestureDetector(
                        onTap: () => _showProjectBottomSheet(project),
                        child: Column(
                          children: [
                            // Label
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: cCardBg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: (project['color'] as Color).withValues(alpha: 0.5),
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                project['name'] as String,
                                style: GoogleFonts.inter(
                                  fontSize: 9,
                                  color: cTextPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 4),
                            // Pin
                            Icon(
                              Icons.location_on,
                              color: project['color'] as Color,
                              size: 36,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              
              // Current location marker
              if (_currentLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _currentLocation!,
                      width: 60,
                      height: 60,
                      child: AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              // Pulse effect
                              Container(
                                width: 60 * (1 + _pulseController.value * 0.3),
                                height: 60 * (1 + _pulseController.value * 0.3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: cLimeAccent.withValues(alpha: 0.3 * (1 - _pulseController.value)),
                                ),
                              ),
                              // Center dot
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: cLimeAccent,
                                  border: Border.all(color: cDarkBg, width: 3),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Loading overlay
          if (_isLoading)
            Container(
              color: Colors.black.withValues(alpha: 0.7),
              child: Center(
                child: CircularProgressIndicator(color: cLimeAccent),
              ),
            ),

          // Top header
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                const Spacer(),
                _buildBottomControls(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'location',
            onPressed: () {
              if (_currentLocation != null) {
                _mapController.move(_currentLocation!, 15.0);
              } else {
                _getCurrentLocation();
              }
            },
            backgroundColor: cCardBg,
            child: Icon(Icons.my_location, color: cLimeAccent),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'zoom_in',
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom + 1,
              );
            },
            backgroundColor: cCardBg,
            mini: true,
            child: Icon(Icons.add, color: cTextPrimary),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'zoom_out',
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom - 1,
              );
            },
            backgroundColor: cCardBg,
            mini: true,
            child: Icon(Icons.remove, color: cTextPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: cCardBg.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: cLimeAccent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.arrow_back, color: cDarkBg, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Project Map",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  "${_getFilteredProjects().length} projects",
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: cTextSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.layers_outlined, color: cLimeAccent),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cCardBg.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Show Projects",
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    color: cTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Switch(
                value: _showProjects,
                onChanged: (val) => setState(() => _showProjects = val),
                activeThumbColor: cLimeAccent,
                inactiveTrackColor: Colors.white.withValues(alpha: 0.1),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip("All", Icons.map_outlined),
                const SizedBox(width: 8),
                _buildFilterChip("Mangrove", Icons.park),
                const SizedBox(width: 8),
                _buildFilterChip("Seagrass", Icons.grass),
                const SizedBox(width: 8),
                _buildFilterChip("Salt Marsh", Icons.water),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? cLimeAccent : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? cDarkBg : cTextSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: isSelected ? cDarkBg : cTextSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredProjects() {
    if (_selectedFilter == "All") return _projects;
    return _projects.where((p) => p['type'] == _selectedFilter).toList();
  }

  void _showProjectBottomSheet(Map<String, dynamic> project) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (project['color'] as Color).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.park,
                        color: project['color'] as Color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        project['name'] as String,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          color: cTextPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close, color: cTextSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildInfoRow("Type", project['type'] as String),
                const SizedBox(height: 12),
                _buildInfoRow("Area", "${project['area']} hectares"),
                const SizedBox(height: 12),
                _buildInfoRow("Saplings", "${project['saplings']} planted"),
                const SizedBox(height: 12),
                _buildInfoRow("Status", project['status'] as String),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // TODO: Navigate to project details
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: cLimeAccent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      "View Details",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: cDarkBg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: cTextSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: cTextPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
