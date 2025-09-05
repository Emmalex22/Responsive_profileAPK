import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  // Rxn<File> means a reactive (nullable) File
  var profileImage = Rxn<File>();

  final ImagePicker _picker = ImagePicker();

  // Method to show bottom sheet options
  void showImagePickerOptions() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.green),
              title: const Text("Take Photo"),
              onTap: () {
                pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo, color: Colors.green),
              title: const Text("Choose from Gallery"),
              onTap: () {
                pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text("Remove Photo"),
              onTap: () {
                deleteImage();
              },
            ),
          ],
        ),
      ),
    );
  }

  // Method to pick image from camera or gallery
  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      profileImage.value = File(pickedFile.path);
    }

    // Close the bottom sheet after picking
    Get.back();
  }

  // Method to delete the profile image
  void deleteImage() {
    profileImage.value = null;
    Get.back(); // Close the bottom sheet
  }
}