String toCapital(String text) {
  if (text.isEmpty) return text;

  return text
      .split(RegExp(r'\s+')) // split by one or more whitespace
      .map(
        (word) =>
            word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '',
      )
      .join(' ');
}
