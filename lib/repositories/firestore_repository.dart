import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/announcement_model.dart';

class FirestoreRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // --- ANNOUNCEMENTS (Real-Time CRUD) ---

  // 1. CREATE Announcement
  Future<void> createAnnouncement(AnnouncementModel announcement) async {
    await _firestore.collection('announcements').add(announcement.toFirestore());
  }

  // 2. READ Announcements (Real-time Stream)
  Stream<List<AnnouncementModel>> streamAnnouncements() {
    return _firestore
        .collection('announcements')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => AnnouncementModel.fromFirestore(doc)).toList());
  }

  // 3. UPDATE Announcement
  Future<void> updateAnnouncement(String id, Map<String, dynamic> data) async {
    await _firestore.collection('announcements').doc(id).update(data);
  }

  // 4. DELETE Announcement
  Future<void> deleteAnnouncement(String id) async {
    await _firestore.collection('announcements').doc(id).delete();
  }
}