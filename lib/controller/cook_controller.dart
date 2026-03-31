import 'package:get/get.dart';
import '../models/cook_model.dart';
import '../services/firebase services.dart';

class CookController extends GetxController {
  final FirestoreService firestoreService = FirestoreService();
  var cooks = <Cook>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchCooks();
    super.onInit();
  }

  void fetchCooks() {
    isLoading.value = true;
    firestoreService.getCooks().listen((cookList) {
      cooks.assignAll(cookList);
      isLoading.value = false;
    });
  }
}
