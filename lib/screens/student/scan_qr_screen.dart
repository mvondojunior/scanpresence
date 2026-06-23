import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ScanQrScreen extends StatefulWidget {
  const ScanQrScreen({super.key});

  @override
  State<ScanQrScreen> createState() => _ScanQrScreenState();
}

class _ScanQrScreenState extends State<ScanQrScreen> {

  bool isScanned = false;

  Future<void> markAttendance(String courseId) async {

    final user = FirebaseAuth.instance.currentUser!;
    final uid = user.uid;

    final studentDoc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    final name = studentDoc["name"];

    final docRef = FirebaseFirestore.instance
        .collection("attendance")
        .doc(courseId)
        .collection("students")
        .doc(uid);

    final doc = await docRef.get();

    // 🚨 Anti double scan
    if (doc.exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Déjà marqué présent")),
      );
      return;
    }

    await docRef.set({
      "name": name,
      "time": Timestamp.now(),
      "status": "present",
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Présence enregistrée ✅")),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Scanner QR")),

      body: MobileScanner(
        onDetect: (capture) async {

          if (isScanned) return;

          final barcode = capture.barcodes.first;
          final String code = barcode.rawValue ?? "";

          if (code.isNotEmpty) {

            setState(() => isScanned = true);

            await markAttendance(code);

            Future.delayed(const Duration(seconds: 2), () {
              setState(() => isScanned = false);
            });
          }
        },
      ),
    );
  }
}