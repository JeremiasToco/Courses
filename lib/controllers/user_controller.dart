import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:test/pages/init_page.dart';

class UserController {
  final supabase = Supabase.instance.client;
  RxBool loading = false.obs;

  Future<void> login(String email, String senha) async {
    loading(true);
    try {
      final AuthResponse res = await supabase.auth.signInWithPassword(
        password: senha,
        email: email,
      );
      loading(false);
      Get.offNamed("/home");
    } on AuthApiException catch (e) {
      loading(false);
      Get.snackbar("Error", e.message);
    } catch (e) {
      loading(false);
      Get.snackbar("Error", "Sem conexão com internet");
    }
  }

  Future<void> conta(String nome, String email, String senha) async {
    loading(true);
    try {
      final AuthResponse res = await supabase.auth.signUp(
        email: email,
        password: senha,
        data: {"name": nome},
      );
      loading(false);
      Get.offNamed("/login");
    } on AuthApiException catch (e) {
      loading(false);
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", "Sem conexão com internet");
    }
  }
}
