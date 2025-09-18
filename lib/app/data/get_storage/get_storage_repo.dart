abstract class GetStorageRepo {
  Future<void> putString(String key, String value);
  Future<String?> getString(String key);
}
