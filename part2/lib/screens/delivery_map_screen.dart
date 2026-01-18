import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../models/delivery.dart';
import '../services/location_services.dart';

class DeliveryMapScreen extends StatefulWidget {
  final DeliveryData data;

  const DeliveryMapScreen({super.key, required this.data});

  @override
  State<DeliveryMapScreen> createState() => _DeliveryMapScreenState();
}

class _DeliveryMapScreenState extends State<DeliveryMapScreen> {
  GoogleMapController? _mapController;
  LatLng? _currentLatLng;  // Stores the user's current location as LatLng
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadLocation(); // Load current location when screen starts
  }

  // Fetches current GPS location asynchronously
  Future<void> _loadLocation() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final Position pos = await LocationService.getCurrentPosition();
      _currentLatLng = LatLng(pos.latitude, pos.longitude); // Convert Position into Google Maps LatLng
    } catch (e) {
      _error = e.toString();
    }

    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dest = LatLng(
      widget.data.destination.latitude,
      widget.data.destination.longitude,
    );

    final cameraPosition = CameraPosition(
      target: _currentLatLng ?? dest,
      zoom: 14,
    );

    final markers = <Marker>{
      Marker(
        markerId: const MarkerId("destination"),
        position: dest,
        infoWindow: InfoWindow(
          title: "Destination",
          snippet: widget.data.destination.address,
        ),
      ),
      if (_currentLatLng != null)
        Marker(
          markerId: const MarkerId("current"),
          position: _currentLatLng!,
          infoWindow: const InfoWindow(title: "Your Location"),
        ),
    };

    // Polyline to draw route between current location and destination
    final polylines = <Polyline>{
      if (_currentLatLng != null)
        Polyline(
          polylineId: const PolylineId("route"),
          points: [_currentLatLng!, dest],
          width: 6,
        ),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text("Map • ${widget.data.id}"),
        actions: [
          // Refresh location button
          IconButton(
            onPressed: _loadLocation,
            icon: const Icon(Icons.my_location),
            tooltip: "Refresh Location",
          ),
        ],
      ),
      body: Column(
        children: [
          // Info card
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Customer: ${widget.data.customerName}",
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text("Package: ${widget.data.packageDetails}"),
                    const SizedBox(height: 6),
                    Text("Destination: ${widget.data.destination.address}"),
                  ],
                ),
              ),
            ),
          ),

          // Google Map
          Expanded(
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: cameraPosition,
                  markers: markers,
                  polylines: polylines,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  onMapCreated: (controller) {
                    _mapController = controller;
                  },
                ),

                if (_loading)
                  const Center(
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 10),
                            Text("Getting current location..."),
                          ],
                        ),
                      ),
                    ),
                  ),

                if (_error != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Card(
                        color: Theme.of(context).colorScheme.errorContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const Icon(Icons.error_outline),
                              const SizedBox(width: 10),
                              Expanded(child: Text(_error!)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: (_currentLatLng == null || _mapController == null)
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                final swLat = _currentLatLng!.latitude < dest.latitude
                    ? _currentLatLng!.latitude
                    : dest.latitude;
                final swLng = _currentLatLng!.longitude < dest.longitude
                    ? _currentLatLng!.longitude
                    : dest.longitude;

                final neLat = _currentLatLng!.latitude > dest.latitude
                    ? _currentLatLng!.latitude
                    : dest.latitude;
                final neLng = _currentLatLng!.longitude > dest.longitude
                    ? _currentLatLng!.longitude
                    : dest.longitude;

                final bounds = LatLngBounds(
                  southwest: LatLng(swLat, swLng),
                  northeast: LatLng(neLat, neLng),
                );

                await _mapController!.animateCamera(
                  CameraUpdate.newLatLngBounds(bounds, 60),
                );
              },
              icon: const Icon(Icons.route),
              label: const Text("Fit Route"),
            ),
    );
  }
}
