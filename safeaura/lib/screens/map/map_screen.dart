import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;

  LatLng? _currentLocation;

  bool _isLoadingLocation = true;
  bool _locationPermissionGranted = false;

  MapType _mapType = MapType.normal;
  static const String _mapTypePreferenceKey = 'safeaura_saved_map_type';

  static const LatLng _defaultLocation = LatLng(
    22.3072,
    73.1812,
  );

  @override
  void initState() {
    super.initState();
    _loadSavedMapType();
    _getCurrentLocation();
  }

  // GET CURRENT GPS LOCATION

  Future<void> _getCurrentLocation() async {
    if (mounted) {
      setState(() {
        _isLoadingLocation = true;
      });
    }

    try {
      bool serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        if (!mounted) return;

        setState(() {
          _isLoadingLocation = false;
        });

        _showMessage(
          'Please turn on your device location.',
        );
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;

        setState(() {
          _isLoadingLocation = false;
        });

        _showMessage(
          'Location permission is required.',
        );

        if (permission == LocationPermission.deniedForever) {
          await Geolocator.openAppSettings();
        }

        return;
      }

      Position position =
          await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final LatLng location = LatLng(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      setState(() {
        _currentLocation = location;
        _locationPermissionGranted = true;
        _isLoadingLocation = false;
      });

      _moveToLocation(location);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoadingLocation = false;
      });

      _showMessage(
        'Unable to get location. Please try again.',
      );
    }
  }

  // MOVE MAP TO CURRENT LOCATION

  void _moveToLocation(LatLng location) {
    if (_mapController == null) return;

    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: location,
          zoom: 16,
        ),
      ),
    );
  }

  // MY LOCATION BUTTON

  Future<void> _goToCurrentLocation() async {
    if (_currentLocation == null) {
      await _getCurrentLocation();
      return;
    }

    _moveToLocation(_currentLocation!);
  }

  // LOAD THE LAST SELECTED MAP TYPE

  Future<void> _loadSavedMapType() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedMapType = prefs.getString(_mapTypePreferenceKey);

      final MapType restoredType = switch (savedMapType) {
        'normal' => MapType.normal,
        'satellite' => MapType.hybrid,
        'terrain' => MapType.terrain,
        _ => MapType.normal,
      };

      if (!mounted) return;
      setState(() {
        _mapType = restoredType;
      });
    } catch (_) {
      // If preferences cannot be read, use the default Normal map.
    }
  }

  // CHANGE AND SAVE MAP TYPE

  Future<void> _changeMapType(MapType type) async {
    setState(() {
      _mapType = type;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final String savedName = switch (type) {
        MapType.normal => 'normal',
        MapType.hybrid => 'satellite',
        MapType.terrain => 'terrain',
        MapType.none => 'normal',
        MapType.satellite => 'satellite',
      };
      await prefs.setString(_mapTypePreferenceKey, savedName);
    } catch (_) {
      // The selected map still works for this session if saving fails.
    }

    if (mounted) Navigator.pop(context);
  }

  // MAP TYPE SELECTOR

  void _showMapTypes() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Choose Map Type',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF49378F),
                  ),
                ),

                const SizedBox(height: 18),

                _mapTypeOption(
                  icon: Icons.map_outlined,
                  title: 'Normal',
                  subtitle: 'Roads and places',
                  type: MapType.normal,
                ),

                _mapTypeOption(
                  icon: Icons.satellite_alt,
                  title: 'Satellite',
                  subtitle: 'Satellite imagery with area and road labels',
                  type: MapType.hybrid,
                ),

                _mapTypeOption(
                  icon: Icons.terrain,
                  title: 'Terrain',
                  subtitle: 'Terrain and elevation features',
                  type: MapType.terrain,
                ),

              ],
            ),
          ),
        );
      },
    );
  }

  // MAP TYPE OPTION

  Widget _mapTypeOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required MapType type,
  }) {
    final bool selected = _mapType == type;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _changeMapType(type),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFF0EDFF)
              : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? const Color(0xFF49378F)
                : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF49378F)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: selected
                    ? Colors.white
                    : const Color(0xFF49378F),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF49378F),
              ),
          ],
        ),
      ),
    );
  }

  // SHOW MESSAGE

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  // MAIN SCREEN

  @override
  Widget build(BuildContext context) {
    final LatLng mapLocation =
        _currentLocation ?? _defaultLocation;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // FULL SCREEN GOOGLE MAP

          Positioned.fill(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: mapLocation,
                zoom: 15,
              ),

              onMapCreated: (
                GoogleMapController controller,
              ) {
                _mapController = controller;

                if (_currentLocation != null) {
                  _moveToLocation(
                    _currentLocation!,
                  );
                }
              },

              mapType: _mapType,

              myLocationEnabled:
                  _locationPermissionGranted,

              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,

              zoomGesturesEnabled: true,
              scrollGesturesEnabled: true,
              rotateGesturesEnabled: true,
              tiltGesturesEnabled: true,

              compassEnabled: true,
              mapToolbarEnabled: true,

              // No fixed markers
            ),
          ),

          // LOCATION LOADING

          if (_isLoadingLocation)
            Positioned(
              top: 145,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 7,
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 15,
                      width: 15,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF49378F),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Finding location...',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

          // MAP CONTROLS

          Positioned(
            right: 14,
            bottom: 24,
            child: Column(
              children: [
                // MAP TYPE

                _mapButton(
                  icon: Icons.layers,
                  tooltip: 'Choose map type',
                  onTap: _showMapTypes,
                ),

                const SizedBox(height: 16),

                // MY LOCATION

                _mapButton(
                  icon: Icons.my_location,
                  tooltip: 'My location',
                  onTap: _goToCurrentLocation,
                ),
              ],
            ),
          ),

          // HEADER

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildHeader(),
          ),
        ],
      ),
    );
  }

  // MAP CONTROL BUTTON

  Widget _mapButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          height: 46,
          width: 46,
          child: Tooltip(
            message: tooltip,
            child: Icon(
              icon,
              color: const Color(0xFF49378F),
              size: 23,
            ),
          ),
        ),
      ),
    );
  }

  // PURPLE HEADER

  Widget _buildHeader() {
    return SizedBox(
      width: double.infinity,
      height: 135,
      child: ClipPath(
        clipper: _HeaderWaveClipper(),
        child: Container(
          width: double.infinity,
          height: 135,
          padding: const EdgeInsets.fromLTRB(
            24,
            43,
            24,
            0,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF49378F),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Live Map',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Stay aware. Stay safe.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.white70,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// HEADER WAVE CLIPPER

class _HeaderWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0);

    path.lineTo(
      0,
      size.height - 27,
    );

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height - 2,
      size.width * 0.5,
      size.height - 14,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 28,
      size.width,
      size.height - 4,
    );

    path.lineTo(
      size.width,
      0,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(
    covariant CustomClipper<Path> oldClipper,
  ) {
    return false;
  }
} 