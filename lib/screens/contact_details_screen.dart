import 'package:flutter/material.dart';
import 'dart:io';
import '../models/contact.dart';

class ContactDetailsScreen extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete; // عشان نحذف من هنا كمان لو عايز

  const ContactDetailsScreen({
    super.key,
    required this.contact,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2A38), // نفس الخلفية الداكنة
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.more_vert, color: Colors.white),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          Center(
            child: CircleAvatar(
              radius: 80,
              backgroundImage: contact.imagePath != null
                  ? (contact.imagePath!.startsWith('assets/')
                      ? AssetImage(contact.imagePath!)
                      : FileImage(File(contact.imagePath!)))
                  : null,
              child: contact.imagePath == null
                  ? const Icon(Icons.person, size: 100, color: Colors.grey)
                  : null,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            contact.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            contact.phone,
            style: const TextStyle(color: Colors.white70, fontSize: 22),
          ),
          if (contact.email.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              contact.email,
              style: const TextStyle(color: Colors.white54, fontSize: 18),
            ),
          ],
          const SizedBox(height: 60),
          // أزرار الإجراءات
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildActionButton(Icons.call, Colors.green),
              const SizedBox(width: 30),
              _buildActionButton(Icons.message, Colors.blue),
              const SizedBox(width: 30),
              _buildActionButton(Icons.video_call, Colors.purple),
            ],
          ),
          const Spacer(),
          // زر حذف كبير في الأسفل (زي بعض التصاميم)
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: ElevatedButton(
              onPressed: () {
                onDelete();
                Navigator.pop(context); // نرجع للقائمة بعد الحذف
                Navigator.pop(context); // نرجع تاني عشان الليست تتحدث (أو استخدم setState أحسن)
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: const Size(double.infinity, 56),
              ),
              child: const Text(
                'Delete Contact',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color) {
    return FloatingActionButton(
      mini: false,
      backgroundColor: color,
      onPressed: () {},
      child: Icon(icon, size: 32, color: Colors.white),
    );
  }
}