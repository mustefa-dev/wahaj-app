import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

Future<Position> determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.');
  }

  final userPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation);
  return userPosition;
}

Future<String> getAddressName(double lat, double long) async {
  try {
    List<Placemark> p = await placemarkFromCoordinates(lat, long);
    Placemark place = p[0];
    return "${place.locality}, ${place.subLocality}${place.name!.contains(RegExp(r'[0-9]')) ? '' : ', ${place.name}'}${place.street!.contains(RegExp(r'[0-9]')) ? '' : ', ${place.street}'},";
  } catch (e) {
    return 'unKnown';
  }
}