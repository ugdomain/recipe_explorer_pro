abstract class DBRepo {
  Future<String?> addFeedback(int id);
  Future<List<int>?> getFeedbacks();
}
