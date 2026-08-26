import 'dart:io'; // Needed for the File type — represents an actual file on the phone's storage
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // The camera/gallery picker package

class ReportScreen extends StatefulWidget {
  // StatefulWidget because the captured image changes after the screen loads
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  File? _capturedImage;
  // '?' means this can be null (no image yet) until the user actually takes a photo.
  // Starts as null -> shows a placeholder. Once set -> shows the real image.

  final ImagePicker _picker = ImagePicker();
  // ImagePicker is the "camera app remote control" — it's what actually opens
  // the phone's camera and hands back the photo once taken.

  // ---------- STEP 1: Open the camera and capture a photo ----------
  Future<void> _captureImage() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      // ImageSource.camera opens the CAMERA directly (as opposed to
      // ImageSource.gallery, which would open the phone's photo gallery instead)
      imageQuality: 80,
      // Compresses the image slightly (0-100) to keep file size reasonable
    );

    if (photo != null) {
      // photo is null if the user backed out of the camera without taking a picture
      setState(() {
        _capturedImage = File(photo.path);
        // photo.path is just the file's location on the phone (a String).
        // File(...) turns that path into an actual File object we can display.
      });
    }
  }

  // ---------- STEP 2: Submit button behavior ----------
  void _submitReport() {
    if (_capturedImage == null) {
      // Guard: don't allow submitting without a photo
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please capture an image before submitting')),
      );
      return;
    }

    // In a real app, this is where you'd upload _capturedImage to a server
    // (using the same ApiService pattern from your earlier API lesson —
    // just sending a file instead of JSON).
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report submitted successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Issue'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ---------- IMAGE PREVIEW ----------
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
              ),
              child: _capturedImage == null
                  ? const Center(
                      // Shown BEFORE any photo is taken
                      child: Icon(Icons.image, size: 80, color: Colors.grey),
                    )
                  : ClipRRect(
                      // Shown AFTER a photo is captured
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        _capturedImage!,
                        // '!' asserts it's non-null here, which is safe because
                        // this branch only runs when _capturedImage is NOT null
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
            ),
            const SizedBox(height: 30),

            // ---------- CAPTURE BUTTON ----------
            ElevatedButton.icon(
              onPressed: _captureImage,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Open Camera'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              ),
            ),
            const SizedBox(height: 16),

            // ---------- SUBMIT BUTTON ----------
            ElevatedButton.icon(
              onPressed: _submitReport,
              icon: const Icon(Icons.send),
              label: const Text('Submit'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}