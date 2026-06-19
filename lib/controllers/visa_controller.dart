import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_mate/services/api_service.dart';

class VisaController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  var visaDocuments = <Map<String, dynamic>>[].obs;

  // Fetch visa documents from Firestore
  Future<void> fetchVisaDocuments(String userId) async {
    try {
      final response = await _apiService.get(
        '/v1/projects/your-project-id/databases/(default)/documents/visaDocuments',
        queryParameters: {'userId': userId},
      );
      visaDocuments.value =
          List<Map<String, dynamic>>.from(response.data['documents']);
    } catch (e) {
      // Error is already handled by ApiService
    }
  }

  // Upload a visa document to Firebase Storage
  Future<void> uploadVisaDocument(String userId, String filePath) async {
    try {
      final ref = _storage
          .ref('visaDocuments/$userId/${DateTime.now().toIso8601String()}');
      await ref.putFile(File(filePath));
      final downloadUrl = await ref.getDownloadURL();

      // Save document metadata to Firestore
      await _firestore.collection('visaDocuments').add({
        'userId': userId,
        'fileUrl': downloadUrl,
        'uploadDate': DateTime.now(),
        'status': 'Pending',
      });
      Get.snackbar('Success', 'Document uploaded successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to upload document: $e');
    }
  }

  // Update visa document status
  Future<void> updateDocumentStatus(String documentId, String status) async {
    try {
      await _firestore
          .collection('visaDocuments')
          .doc(documentId)
          .update({'status': status});
      Get.snackbar('Success', 'Document status updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update document status: $e');
    }
  }
}
