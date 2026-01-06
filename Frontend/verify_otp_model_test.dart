import 'package:flutter_test/flutter_test.dart';
import 'package:kasirmadura/data/models/verify_otp_request.dart';
import 'package:kasirmadura/data/models/verify_otp_response.dart';

void main() {
  group('Verify OTP Model Unit Test', () {

    // =====================
    // Test VerifyOtpRequest
    // =====================
    test('VerifyOtpRequest.toJson menghasilkan phone dan otp yang benar', () {
      // Arrange
      final request = VerifyOtpRequest(
        phone: '081234567890',
        otp: '123456',
      );

      // Act
      final json = request.toJson();

      // Assert
      expect(json, isA<Map<String, dynamic>>());
      expect(json['phone'], '081234567890');
      expect(json['otp'], '123456');
    });

    // =====================
    // Test VerifyOtpResponse - sukses
    // =====================
    test('VerifyOtpResponse.fromJson memetakan response sukses', () {
      // Arrange
      final Map<String, dynamic> json = {
        'success': true,
        'message': 'OTP valid',
      };

      // Act
      final response = VerifyOtpResponse.fromJson(json);

      // Assert
      expect(response.success, true);
      expect(response.message, 'OTP valid');
    });

    // =====================
    // Test VerifyOtpResponse - gagal / message null
    // =====================
    test('VerifyOtpResponse.fromJson memberi default value saat json kosong', () {
      // Arrange
      final Map<String, dynamic> json = {};

      // Act
      final response = VerifyOtpResponse.fromJson(json);

      // Assert
      expect(response.success, false);
      expect(response.message, null);
    });

  });
}
