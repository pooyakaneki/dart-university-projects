content = """import 'dart:io';

void main() {
  List<double> grades = [];

  stdout.write('تعداد نمرات را وارد کنید: ');
  int count = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < count; i++) {
    stdout.write('نمره نفر ${i + 1} را وارد کنید: ');
    double grade = double.parse(stdin.readLineSync()!);
    grades.add(grade);
  }

  if (grades.isEmpty) {
    print('هیچ نمره‌ای وارد نشده است.');
    return;
  }

  double sum = 0;
  int passedCount = 0;

  for (double grade in grades) {
    sum += grade;

    if (grade > 10) {
      passedCount++;
    }
  }

  double average = sum / grades.length;

  print('\\n--- نتیجه ---');
  print('میانگین نمرات: ${average.toStringAsFixed(2)}');
  print('تعداد نمرات بیشتر از ۱۰: $passedCount نفر');
}
"""
path = "/mnt/data/grades_average.dart"
with open(path, "w", encoding="utf-8") as f:
    f.write(content)
print(path)
