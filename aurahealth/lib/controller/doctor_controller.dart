import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doctor_model.dart';

class DoctorController {
  Future<List<Doctors>> fetchDoctors() async {
  try {
    final response = await http.get(
      Uri.parse("https://doctorsapi.com/api/doctors"),
      headers: {
        "api-key": "hk_mogycwqt6441986503ee45cc0567096402810a3b313e65a80d07c105de15df60d4ba4439",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return doctor.fromJson(data).doctors;
    } else {
      throw Exception("Server Error ${response.statusCode}");
    }
  } catch (e) {
    throw Exception("API Failed: $e");
  }
}
}