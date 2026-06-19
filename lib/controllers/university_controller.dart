import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_mate/services/api_service.dart';

class UniversityController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var universities = <Map<String, dynamic>>[].obs;

  // Fetch universities from Firestore
  Future<void> fetchUniversities() async {
    try {
      final response = await _apiService.get(
        '/v1/projects/your-project-id/databases/(default)/documents/universities',
      );
      universities.value =
          List<Map<String, dynamic>>.from(response.data['documents']);
    } catch (e) {
      // Error is already handled by ApiService
    }
  }

  // Compare universities
  List<Map<String, dynamic>> compareUniversities(List<String> universityIds) {
    return universities
        .where((university) => universityIds.contains(university['id']))
        .toList();
  }

  // Save favorite universities
  Future<void> saveFavoriteUniversities(
      String userId, List<String> universityIds) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'favoriteUniversities': universityIds,
      });
      Get.snackbar('Success', 'Favorite universities saved successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save favorite universities: $e');
    }
  }
}
