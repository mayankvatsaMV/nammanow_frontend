import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';

class LocationService {
  // ===============================
  // PUBLIC METHOD
  // ===============================
  Future<Map<String, dynamic>?> getUserLocationData() async {
    try {
      // 1️⃣ Check service enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception("Location services disabled");
      }

      // 2️⃣ Handle permission (mobile only)
      if (!kIsWeb) {
        PermissionStatus status = await Permission.locationWhenInUse.request();

        if (!status.isGranted) {
          throw Exception("Location permission denied");
        }
      }

      // 3️⃣ Get Position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double lat = position.latitude;
      double lon = position.longitude;

      print("Latitude: $lat");
      print("Longitude: $lon");

      // 4️⃣ Reverse Geocode via OSM
      final address = await _reverseGeocode(lat, lon);

      return {
        "latitude": lat,
        "longitude": lon,
        "city": address?["city"],
        "state": address?["state"],
        "country": address?["country"],
      };
    } catch (e) {
      print("LocationService error: $e");
      return null;
    }
  }

  // ===============================
  // PRIVATE REVERSE GEOCODE
  // ===============================
  Future<Map<String, dynamic>?> _reverseGeocode(double lat, double lon) async {
    try {
      /// ==========================
      /// 🌐 WEB VERSION (No CORS)
      /// ==========================
      if (kIsWeb) {
        List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);

        if (placemarks.isNotEmpty) {
          final place = placemarks.first;

          return {
            "city":
                place.locality ??
                place.subAdministrativeArea ??
                place.administrativeArea ??
                "Unknown City",

            "state": place.administrativeArea ?? "Unknown State",

            "country": place.country ?? "Unknown Country",

            "locality": place.subLocality ?? place.locality ?? "Unknown Area",
          };
        }

        return null;
      }

      /// ==========================
      /// 📱 MOBILE VERSION (OSM API)
      /// ==========================
      final originalUrl =
          "https://nominatim.openstreetmap.org/reverse?lat=$lat&lon=$lon&format=json";

      final url = Uri.parse(originalUrl);

      final response = await http.get(
        url,
        headers: {"User-Agent": "nammawave-app"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final address = data["address"];

        return {
          "city": address["city"] ?? address["town"] ?? address["village"],
          "state": address["state"],
          "country": address["country"],
        };
      } else {
        print("Status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Reverse geocode error: $e");
      return null;
    }
  }
}
