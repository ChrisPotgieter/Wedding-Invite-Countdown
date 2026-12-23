import 'package:flutter_test/flutter_test.dart';
import 'package:weddingsite2/core/theme/app_colors.dart';
import 'package:weddingsite2/core/utils/wedding_countdown.dart';

void main() {
  test('AppColors expose shared palette tokens', () {
    expect(AppColors.gold.toARGB32(), isNonZero);
    expect(AppColors.charcoal.toARGB32(), isNonZero);
  });

  test('WeddingCountdown formats remaining time', () {
    final target = DateTime(2030, 1, 1);
    final text = WeddingCountdown.format(
      target,
      now: DateTime(2029, 12, 1),
    );
    expect(text.split(' : '), hasLength(6));
  });
}
