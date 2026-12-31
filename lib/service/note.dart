import 'package:supabase_flutter/supabase_flutter.dart';

class DataNotes {
  final supa = Supabase.instance.client;

  create(String title, String content,String  created_at){
supa.from('notes').insert({
      'title': title,
      'content': content,
      'created_at': created_at,
    });
  }
  read(){}
  update(){}
  delete(){}
  upload(){}
}