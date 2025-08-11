import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  LatLng? _currentPosition;

  @override
  void initState() {
    super.initState();
    _getPermissionAndLocation();
  }

  Future<void> _getPermissionAndLocation() async {
    await Permission.location.request();
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
    });
  }

  Future<void> _fetchAndReturnAddress() async {
    if (_currentPosition == null) return;

    List<Placemark> placemarks = await placemarkFromCoordinates(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
    );

    if (placemarks.isNotEmpty) {
      final place = placemarks.first;
      final address = {
        'street': place.street ?? '',
        'apartment': place.name ?? '',
        'city': place.locality ?? '',
        'state': place.administrativeArea ?? '',
        'postalCode': place.postalCode ?? '',
        'localicy': place.subLocality ?? '',
      };

      Navigator.pop(context, address); // Return to AddressScreen with data
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Location")),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _currentPosition!,
                    zoom: 15,
                  ),
                  onMapCreated: (controller) => _mapController = controller,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: SizedBox(
                    width: SizeUtils.screenWidth(context),
                    height: SizeUtils.screenHeight(context) * 0.06,
                    child: ElevatedButton(
                      onPressed: _fetchAndReturnAddress,
                      child: const Text("Use This Location"),
                    ),
                  ),
                )
              ],
            ),
    );
  }
}
