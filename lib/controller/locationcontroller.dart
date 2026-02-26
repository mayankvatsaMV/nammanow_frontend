import 'package:get/get.dart';

class LocationController extends GetxController {

  var city = "".obs;
  var cityCode = "".obs;
  var locality = "".obs;
  var state = "".obs;

  void setLocation({
    required String cityName,
    required String cityCodeValue,
    required String localityName,
    required String stateName,
  }) {
    city.value = cityName;
    cityCode.value = cityCodeValue;
    locality.value = localityName;
    state.value = stateName;
  }
}