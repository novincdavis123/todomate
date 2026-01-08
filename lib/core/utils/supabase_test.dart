import 'package:supabase_flutter/supabase_flutter.dart';

final client = Supabase.instance.client;

Future<void> testSupabase() async {
  try {
    final data = await client.from('todos').select();
    print('Todos: $data');
  } catch (e) {
    print('Error fetching todos: $e');
  }
}
