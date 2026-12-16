content = """import 'dart:io';

void main() {
  stdout.write('سال تولد خود را وارد کنید: ');
  int birthYear = int.parse(stdin.readLineSync()!);

  int currentYear = DateTime.now().year;
  int age = currentYear - birthYear;

  print('سن شما: $age سال');
}
"""
path = "/mnt/data/calculate_age.dart"
with open(path, "w", encoding="utf-8") as f:
    f.write(content)
print(path)
