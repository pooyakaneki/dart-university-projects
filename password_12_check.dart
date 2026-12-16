content = """import 'dart:io';

void main() {
  String password = '1234';

  while (true) {
    stdout.write('رمز عبور را وارد کنید: ');
    String enteredPassword = stdin.readLineSync() ?? '';

    if (enteredPassword == password) {
      print('رمز درست است.');
      break;
    } else {
      print('رمز نادرست است. دوباره تلاش کنید.');
    }
  }
}
"""
path = "/mnt/data/password_check.dart"
with open(path, "w", encoding="utf-8") as f:
    f.write(content)
print(path)
