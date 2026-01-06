import 'package:flutter_test/flutter_test.dart';
import 'package:kasirmadura/data/models/forgot_password_request.dart';
import 'package:kasirmadura/data/models/forgot_password_response.dart';

void main() {
  group('Forgot Password Model Unit Test', () {

    // =====================
    // Test ForgotPasswordRequest
    // =====================
    test('ForgotPasswordRequest.toJson menghasilkan phone yang benar', () {
      // Arrange
      final request = ForgotPasswordRequest(
        phone: '081234567890',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json, isA<Map<String, dynamic>>());
      expect(json['phone'], '081234567890');
    });

    // =====================
    // Test ForgotPasswordResponse - sukses
    // =====================
    test('ForgotPasswordResponse.fromJson memetakan response sukses', () {
      // Arrange
      final Map<String, dynamic> json = {
        'success': true,
        'message': 'OTP berhasil dikirim',
      };

      // Act
      final response = ForgotPasswordResponse.fromJson(json);

      // Assert
      expect(response.success, true);
      expect(response.message, 'OTP berhasil dikirim');
    });

    // =====================
    // Test ForgotPasswordResponse - default value
    // =====================
    test('ForgotPasswordResponse.fromJson memberi default value jika json kosong', () {
      // Arrange
      final Map<String, dynamic> json = {};

      // Act
      final response = ForgotPasswordResponse.fromJson(json);

      // Assert
      expect(response.success, false);
      expect(response.message, '');
    });

  });
}
