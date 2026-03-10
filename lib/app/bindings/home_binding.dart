import 'package:get/get.dart';
import '../modules/home/home_controller.dart';
import '../data/repositories/task_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskRepository>(() => TaskRepository());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
