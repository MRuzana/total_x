import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationProvider with ChangeNotifier {
  Position? _currentPosition;
  String? _currentCity;
  bool _isLoading = false;

  Position? get currentPosition => _currentPosition;
  String? get currentCity => _currentCity;
  bool get isLoading => _isLoading;

  Future<void> startLocationUpdates() async {
    try {
      _isLoading = true;
      _currentCity = 'Fetching location...';
      notifyListeners();

      // Check location service
      bool serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        _currentCity = 'Location service disabled';
        await Geolocator.openLocationSettings();
        return;
      }

      // Check permission
      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _currentCity = 'Permission denied';
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      await updatePosition(position);
    } catch (e) {
      _currentCity = 'Unable to fetch location';
      log('Location error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePosition(Position position) async {
    _currentPosition = position;
    await _updateCityName(position);
    notifyListeners();
  }

  Future<void> _updateCityName(Position position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        _currentCity =
            placemarks.first.locality ??
            placemarks.first.subAdministrativeArea ??
            'Unknown city';
      } else {
        _currentCity = 'Unknown city';
      }
    } catch (e) {
      _currentCity = 'Error fetching city';
      log('Geocoding error: $e');
    }
  }
}
