content = """import 'dart:io';

void main() {
  stdout.write('نام دانش‌آموز را وارد کنید: ');
  String name = stdin.readLineSync() ?? '';

  stdout.write('سن دانش‌آموز را وارد کنید: ');
  int age = int.parse(stdin.readLineSync()!);

  stdout.write('معدل دانش‌آموز را وارد کنید: ');
  double average = double.parse(stdin.readLineSync()!);

  print('\\n--- اطلاعات دانش‌آموز ---');
  print('نام: $name');
  print('سن: $age');
  print('معدل: $average');

  if (average >= 10) {
    print('وضعیت: قبول شده است.');
  } else {
    print('وضعیت: مردود شده است.');
  }
}
"""
path = "/mnt/data/student_status.dart"
with open(path, "w", encoding="utf-8") as f:
    f.write(content)
print(path)
