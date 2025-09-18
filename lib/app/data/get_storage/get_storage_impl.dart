import 'dart:developer';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import 'get_storage_repo.dart';

class GetStorageRepoImpl extends GetStorageRepo {
  FlutterSecureStorage get storage => FlutterSecureStorage();

  @override
  Future<String?> getString(String key) async {
    try {
      return await storage.read(key: key);
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
      return null;
    }
  }

  @override
  Future<void> putString(String key, String value) async {
    try {
      await storage.write(key: key, value: value);
    } catch (e) {
      log(e.toString());
    }
  }
}
