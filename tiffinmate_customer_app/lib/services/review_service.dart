import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/review_model.dart';
import '../core/mock/mock_reviews.dart';
import '../core/env/app_env.dart';

class ReviewService {
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<List<ReviewModel>> getReviews(String providerId) async {
    final client = _client;
    if (client == null) {
      return MockReviews.reviews.where((r) => r.providerId == providerId).toList();
    }

    try {
      final response = await client
          .from('reviews')
          .select()
          .eq('provider_id', providerId);
      return (response as List)
          .map((json) => ReviewModel.fromJson(json))
          .toList();
    } catch (_) {
      return MockReviews.reviews.where((r) => r.providerId == providerId).toList();
    }
  }

  Future<bool> submitReview(ReviewModel review) async {
    final client = _client;
    if (client == null) {
      MockReviews.reviews.add(review);
      return true;
    }

    try {
      await client.from('reviews').insert(review.toJson());
      return true;
    } catch (_) {
      return false;
    }
  }
}
