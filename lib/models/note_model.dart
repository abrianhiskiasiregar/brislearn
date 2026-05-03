import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String? id;
  final String title;
  final String description;
  final String category;
  final DateTime createdAt;
  final String userId;

  NoteModel({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.createdAt,
    required this.userId,
  });

  // Konversi dari Firestore document ke NoteModel
  factory NoteModel.fromMap(Map<String, dynamic> map, String docId) {
    return NoteModel(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      createdAt: (map['created_at'] as Timestamp).toDate(),
      userId: map['user_id'] ?? '',
    );
  }

  // Konversi dari NoteModel ke Map untuk Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'created_at': Timestamp.fromDate(createdAt),
      'user_id': userId,
    };
  }

  NoteModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? createdAt,
    String? userId,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
    );
  }
}

// Daftar kategori
const List<String> kCategories = [
  'Pemrograman',
  'Basis Data',
  'Jaringan',
  'Kecerdasan Buatan',
  'UI/UX Design',
  'Mobile Development',
  'Web Development',
  'Lainnya',
];

// Warna untuk setiap kategori
const Map<String, int> kCategoryColors = {
  'Pemrograman': 0xFF1565C0,
  'Basis Data': 0xFF2E7D32,
  'Jaringan': 0xFF6A1B9A,
  'Kecerdasan Buatan': 0xFF00838F,
  'UI/UX Design': 0xFFAD1457,
  'Mobile Development': 0xFFE65100,
  'Web Development': 0xFF3949AB,
  'Lainnya': 0xFF546E7A,
};
