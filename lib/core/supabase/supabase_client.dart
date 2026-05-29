import 'package:supabase_flutter/supabase_flutter.dart';

// Constantes de configuração — substitua pelos seus valores
const String supabaseUrl = 'https://qbouoalwmhtnhupqxeux.supabase.co';
const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFib3VvYWx3bWh0bmh1cHF4ZXV4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzk5MzUxMjIsImV4cCI6MjA5NTUxMTEyMn0.F_jaec0Hm3VSzKSyXnwkkxvYCVWrXD0rUk2hf7jJrIo';

// Atalho global para acessar o cliente Supabase em qualquer lugar
final supabase = Supabase.instance.client;