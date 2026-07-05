import 'package:geolocator/geolocator.dart';

class AppPermissions {
  static Future<bool> checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.always || 
           permission == LocationPermission.whileInUse;
  }

  static Future<bool> checkCameraPermission() async {
    // Note: ImagePicker.pickImage handles permission requests on most platforms
    // But you can add explicit checks here if using a permission handler package
    return true; 
  }

  static Future<bool> checkGalleryPermission() async {
    return true;
  }
}
