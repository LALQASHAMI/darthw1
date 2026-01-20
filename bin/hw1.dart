// ========================= HW1 - Solutions (All in One File) =========================

void main() {
// ------------------------- Q1 Tests -------------------------
print("===== Q1 =====");
print("Input: 0 -> Output: ${switchNumber(0)}"); // 1
print("Input: 1 -> Output: ${switchNumber(1)}"); // 0

// ------------------------- Q2 Tests (3 Cases) -------------------------
print("\n===== Q2 =====");
print('Case 1: "toosmallword" -> ${containsAllEnglishLetters("toosmallword")}'); // false
print('Case 2: "abcdefghijklmNOPQRSTUVWXYZ" -> ${containsAllEnglishLetters("abcdefghijklmNOPQRSTUVWXYZ")}'); // true
print('Case 3: "The quick brown fox jumps over three meter and better than a lazy dog" -> '
'${containsAllEnglishLetters("The quick brown fox jumps over three meter and better than a lazy dog")}'); // true

// ------------------------- Q3 Tests (3 Cases) -------------------------
print("\n===== Q3 =====");
print('Case 1: "mississippi" -> ${countOccurrencesMap("mississippi")}');
print('Case 2: "successful" -> ${countOccurrencesMap("successful")}');
print('Case 3: "irresistibility" -> ${countOccurrencesMap("irresistibility")}');

// ------------------------- Extra Credit Tests -------------------------
print("\n===== Extra Credit (Alphabetical Order) =====");
print('Case 1: "mississippi"');
printOccurrencesSorted("mississippi");

print('\nCase 2: "successful"');
printOccurrencesSorted("successful");

print('\nCase 3: "espresso"');
printOccurrencesSorted("espresso");
}

// ================================== Q1 ==================================
// receives a number (0 or 1) and returns the other
int switchNumber(int n) {
if (n == 0) {
return 1;
} else {
return 0;
}
}

// ================================== Q2 ==================================
// checks whether the string contains all English letters (26 letters)
// - remove spaces
// - convert to same case
// - count letters only (a-z)
bool containsAllEnglishLetters(String text) {
text = text.toLowerCase().replaceAll(' ', '');

Set<String> letters = {};

for (int i = 0; i < text.length; i++) {
String ch = text[i];

// keep letters only: a-z (ASCII 97..122)
int code = ch.codeUnitAt(0);
if (code >= 97 && code <= 122) {
letters.add(ch);
}
}

return letters.length == 26;
}

// ================================== Q3 ==================================
// counts occurrences of each letter and returns the resulting map
Map<String, int> countOccurrencesMap(String text) {
Map<String, int> result = {};

for (int i = 0; i < text.length; i++) {
String ch = text[i];

if (result.containsKey(ch)) {
result[ch] = result[ch]! + 1;
} else {
result[ch] = 1;
}
}

return result;
}

// =============================== Extra Credit ===============================
// uses a List, then prints occurring letters in alphabetic order
void printOccurrencesSorted(String text) {
List<String> chars = text.split('');
Map<String, int> map = {};

for (int i = 0; i < chars.length; i++) {
String ch = chars[i];

if (map.containsKey(ch)) {
map[ch] = map[ch]! + 1;
} else {
map[ch] = 1;
}
}

List<String> keys = map.keys.toList();
keys.sort(); // alphabetical

for (String key in keys) {
print('$key: ${map[key]}');
}
}
