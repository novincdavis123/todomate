import 'dart:developer';
import 'package:supabase_flutter/supabase_flutter.dart';

final client = Supabase.instance.client;

Future<void> testSupabase() async {
  try {
    final data = await client.from('todos').select();
    log('Todos: $data');
  } catch (e) {
    log('Error fetching todos: $e');
  }
}
