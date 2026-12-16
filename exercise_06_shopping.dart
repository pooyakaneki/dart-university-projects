content = """import 'dart:io';

void main() {
  List<String> shoppingList = [];

  print('لیست خرید را وارد کنید.');
  print('برای پایان، کلمه پایان را بنویسید.');

  while (true) {
    stdout.write('نام کالا: ');
    String item = stdin.readLineSync() ?? '';

    if (item.trim() == 'پایان') {
      break;
    }

    if (item.trim().isNotEmpty) {
      shoppingList.add(item.trim());
    }
  }

  print('\\n--- لیست خرید شما ---');

  if (shoppingList.isEmpty) {
    print('لیست خرید خالی است.');
  } else {
    for (int i = 0; i < shoppingList.length; i++) {
      print('${i + 1}. ${shoppingList[i]}');
    }
  }
}
"""
path = "/mnt/data/shopping_list.dart"
with open(path, "w", encoding="utf-8") as f:
    f.write(content)
print(path)
