import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/customer_model.dart';
import '../core/env/app_env.dart';

class AuthService {
  /// Safely get the Supabase client
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (e) {
      return null;
    }
  }

  /// Sign up a new customer
  Future<AuthResponse> signUpCustomer({
    required String fullName,
    required String email,
    required String password,
    required String phone,
    required String area,
  }) async {
    final client = _client;
    if (client == null) {
      throw 'Supabase is not configured. Please check your environment variables.';
    }

    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
      );

      final user = response.user;
      if (user != null) {
        await client.from('profiles').insert({
          'id': user.id,
          'full_name': fullName,
          'email': email,
          'phone': phone,
          'role': 'customer',
          'area': area,
          'is_blocked': false,
        });
      }

      return response;
    } on AuthException catch (e) {
      throw e.message;
    } catch (e) {
      throw 'An unexpected error occurred during signup: $e';
    }
  }

  /// Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final client = _client;
    if (client == null) {
      // For V1 Bootstrap, we can allow a "mock" login if not configured
      // But based on the error, we should probably just throw or handle it
      throw 'Supabase is not configured. Run with --dart-define to enable authentication.';
    }

    try {
      return await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      throw e.message;
    } catch (e) {
      throw 'An unexpected error occurred during signin: $e';
    }
  }

  /// Sign out
  Future<void> signOut() async {
    await _client?.auth.signOut();
  }

  /// Get current auth user
  User? getCurrentUser() {
    return _client?.auth.currentUser;
  }

  /// Get current profile from the database
  Future<CustomerModel?> getCurrentProfile() async {
    final client = _client;
    final user = client?.auth.currentUser;
    if (client == null || user == null) return null;

    try {
      final response = await client
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();
      
      return CustomerModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Check if logged in
  bool isLoggedIn() {
    return _client?.auth.currentSession != null;
  }
}
