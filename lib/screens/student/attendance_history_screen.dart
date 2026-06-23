import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceHistory extends StatelessWidget {

  final String courseId;

  const AttendanceHistory({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Historique")),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("attendance")
            .doc(courseId)
            .collection("students")
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {

              final data = docs[index];

              return ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text(data["name"]),
                subtitle: Text(data["status"]),
              );
            },
          );
        },
      ),
    );
  }
}