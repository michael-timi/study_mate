import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_mate/services/api_service.dart';

class BudgetController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var budgets = <Map<String, dynamic>>[].obs;

  // Fetch budgets from Firestore
  Future<void> fetchBudgets(String userId) async {
    try {
      final response = await _apiService.get(
        '/v1/projects/your-project-id/databases/(default)/documents/budgets',
        queryParameters: {'userId': userId},
      );
      budgets.value =
          List<Map<String, dynamic>>.from(response.data['documents']);
    } catch (e) {
      // Error is already handled by ApiService
    }
  }

  // Add a new budget
  Future<void> addBudget(Map<String, dynamic> budgetData) async {
    try {
      await _firestore.collection('budgets').add(budgetData);
      Get.snackbar('Success', 'Budget added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add budget: $e');
    }
  }

  // Update a budget
  Future<void> updateBudget(
      String budgetId, Map<String, dynamic> updatedData) async {
    try {
      await _firestore.collection('budgets').doc(budgetId).update(updatedData);
      Get.snackbar('Success', 'Budget updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update budget: $e');
    }
  }

  // Delete a budget
  Future<void> deleteBudget(String budgetId) async {
    try {
      await _firestore.collection('budgets').doc(budgetId).delete();
      Get.snackbar('Success', 'Budget deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete budget: $e');
    }
  }
}
