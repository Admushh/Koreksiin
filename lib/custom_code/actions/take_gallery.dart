// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'dart:async';
import 'package:image_picker/image_picker.dart';

Future<FFUploadedFile?> takeGallery() async {
  try {
    final ImagePicker picker = ImagePicker();
    // Pick an image
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image == null) {
      return null;
    }
    
    File file = File(image.path);

    // Return as a single FFUploadedFile
    return FFUploadedFile(
      name: image.path.split('/').last,
      bytes: file.readAsBytesSync(),
    );
  } catch (e) {
    print('Error picking image from gallery: $e');
    return null;
  }
}
