import 'package:flutter/material.dart';

class RsvpModel {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();
  bool rsvpValue = false;
  bool alcoholValue = false;

  RsvpModel();

  //Constructor to initiate
  RsvpModel.fromForm(String name, String lastname, String email,
      String comments, bool rsvpValue, bool alcoholValue) {
    nameController.text = name;
    lastNameController.text = lastname;
    emailController.text = email;
    commentsController.text = comments;
    rsvpValue = rsvpValue;
    alcoholValue = alcoholValue;
  }

  // Exporting function thingy
  Map<String, dynamic> toJson() {
    return {
      'name': nameController.text,
      'lastName': nameController.text,
      'email': nameController.text,
      'comments': commentsController.text,
    };
  }

  // Load from JSON
/*  factory RsvpModel.fromJson(Map<String, dynamic> json) {
    return RsvpModel.fromForm(json['name'] ?? '');
  }
*/
  // === Validators ===
  static String? validateString(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Value is required';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }

    return null;
  }
}
