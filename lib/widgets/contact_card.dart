import 'package:flutter/material.dart';
import 'dart:io';
import '../models/contact.dart';
import '../screens/contact_details_screen.dart'; 

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete;

  const ContactCard({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(  
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ContactDetailsScreen(contact: contact, onDelete: onDelete),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: const Color(0xFFF5E6D3), 
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: contact.imagePath != null
                        ? DecorationImage(
                            image: contact.imagePath!.startsWith('assets/')
                                ? AssetImage(contact.imagePath!)
                                : FileImage(File(contact.imagePath!)),
                            fit: BoxFit.cover,
                          )
                        : null,
                    color: contact.imagePath == null ? Colors.grey[300] : null,
                  ),
                  child: contact.imagePath == null
                      ? const Icon(Icons.person, size: 40, color: Colors.grey)
                      : null,
                ),
                const SizedBox(height: 8),
                Text(
                  contact.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(contact.phone, style: const TextStyle(color: Colors.grey), textAlign: TextAlign.center),
                if (contact.email.isNotEmpty)
                  Text(contact.email, style: const TextStyle(color: Colors.grey), textAlign: TextAlign.center),
              ],
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}