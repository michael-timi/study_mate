import 'package:get/get.dart';
import 'package:study_mate/services/api_service.dart';

class ScholarshipController extends GetxController {
  final ApiService _apiService = Get.find();
  var scholarships = <Map<String, dynamic>>[].obs;

  Future<void> fetchScholarships() async {
    try {
      final response = await _apiService.get(
        '/v1/projects/your-project-id/databases/(default)/documents/scholarships',
      );
      scholarships.value =
          List<Map<String, dynamic>>.from(response.data['documents']);
    } catch (e) {
      // Error is already handled by ApiService
    }
  }
}
