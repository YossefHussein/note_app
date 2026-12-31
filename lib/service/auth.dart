import 'package:supabase_flutter/supabase_flutter.dart';

class AuthSupa {
  final supa = Supabase.instance.client.auth;

  signUp(String email, String password) async {
    return supa.signUp(email: email, password: password);
  }

   signIn(String email, String password) async {
    return await supa.signInWithPassword(email: email, password: password);
  }


   logout(String email, String password) async {
    return await supa.signOut();
  }
}