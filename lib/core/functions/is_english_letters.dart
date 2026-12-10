// TODO البحث بالإنجليزي مبيشتغلش مع الحروف الكابيتال
bool isEnglishLetters({required String text}) {
  var trimText = text.trim();
  return RegExp('[a-z]').hasMatch(trimText);
}
