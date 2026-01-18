import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position> getCurrentPosition() async { // Fetches current device location
    final serviceEnabled = await Geolocator.isLocationServiceEnabled(); // Check if GPS is enabled
    if (!serviceEnabled) throw Exception("Location service is disabled.");

    LocationPermission permission = await Geolocator.checkPermission(); // Check location permission status
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception("Location permission denied.");
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied.");
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high, // Use high accuracy for map routing
    );
  }
}
