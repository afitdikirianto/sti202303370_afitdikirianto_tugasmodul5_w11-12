import 'package:geolocator/geolocator.dart';
import 'permission_service.dart';

class LocationService {
  static Future<Position?> getCurrent() async {
    final ok = await PermissionService.ensurePermission();
    if (!ok) return null;

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  static Stream<Position>? track({bool highAccuracy = true}) {
    final settings = LocationSettings(
      accuracy: highAccuracy ? LocationAccuracy.high : LocationAccuracy.low,
      distanceFilter: 10,
    );

    return Geolocator.getPositionStream(locationSettings: settings);
  }
}
