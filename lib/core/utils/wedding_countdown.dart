// Formats the remaining time until [target] as `MM : WW : DD : HH : MM : SS`.
class WeddingCountdown {
  WeddingCountdown._();

  static String format(DateTime target, {DateTime? now}) {
    final diff = target.difference(now ?? DateTime.now());

    if (diff.isNegative) {
      return '00 : 00 : 00 : 00 : 00 : 00';
    }

    final totalSeconds = diff.inSeconds;
    final totalMinutes = diff.inMinutes;
    final totalHours = diff.inHours;
    final totalDays = diff.inDays;

    final months = totalDays ~/ 30;
    final weeks = (totalDays % 30) ~/ 7;
    final days = totalDays % 7;
    final hours = totalHours % 24;
    final minutes = totalMinutes % 60;
    final seconds = totalSeconds % 60;

    return '${_pad(months)} : ${_pad(weeks)} : ${_pad(days)} : ${_pad(hours)} : ${_pad(minutes)} : ${_pad(seconds)}';
  }

  static String _pad(int value) => value.toString().padLeft(2, '0');
}
