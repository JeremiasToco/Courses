import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseController {
  final sb = Supabase.instance.client;
  RxBool loading = false.obs;
  List<Map<String, dynamic>> courses = [];

  Future<void> register(String title, String description) async {
    loading(true);
    try {
      var res = await sb
          .from("courses")
          .insert({"title": title, "description": description});
      loading(false);
      Get.snackbar("Sucesso", "Curso registrado com sucesso!");
      Get.offNamed("/home");
    } catch (e) {
      loading(false);
      print(e);
    }
  }

  Future<void> listCourses() async {
    loading(true);
    try {
      var res = await sb.from("courses").select();
      //print(res);
      courses.addAll(res);
      print(courses);
      loading(false);
    } catch (e) {
      loading(false);
      print(e);
    }
  }

  Future<void> deleteCourse(id) async {
    loading(true);
    try {
      await sb.from("courses").delete().eq("id", id);
      loading(false);
      Get.snackbar("error", "Curso deletado com sucesso!");
    } catch (e) {
      loading(false);
      Get.snackbar("error", "${e}");
    }
  }
}
