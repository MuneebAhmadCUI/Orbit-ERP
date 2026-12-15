import 'package:get/get.dart';
import '../models/announcement_model.dart';
import '../repositories/firestore_repository.dart';

class FirestoreController extends GetxController {
  final FirestoreRepository _repository = FirestoreRepository();

  // Reactive list of announcements
  final RxList<AnnouncementModel> announcements = <AnnouncementModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Bind the Firestore real-time stream directly to the GetX RxList
    announcements.bindStream(_repository.streamAnnouncements());
  }

  // --- CRUD Operations ---

  Future<void> addAnnouncement(String title, String content, String author) async {
    final newAnnouncement = AnnouncementModel(
      id: '', // Firestore will auto-generate this
      title: title,
      content: content,
      author: author,
      timestamp: DateTime.now(),
    );
    await _repository.createAnnouncement(newAnnouncement);
  }

  Future<void> editAnnouncement(String id, String newTitle, String newContent) async {
    await _repository.updateAnnouncement(id, {
      'title': newTitle,
      'content': newContent,
    });
  }

  Future<void> removeAnnouncement(String id) async {
    await _repository.deleteAnnouncement(id);
  }
}