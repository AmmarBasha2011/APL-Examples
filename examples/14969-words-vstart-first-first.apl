# مثال 14969 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع أول عنصر
# words filter vstart, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14969-words-vstart-first-first.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w[0] في "aeiou":
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "", "حالة 2")
تأكد_يساوي(ف("the item jumps over jumps ocean"), "i", "حالة 3")
تأكد_يساوي(ف("over data purple level purple stone"), "o", "حالة 4")
تأكد_يساوي(ف("banana brown radar bridge the quick cloud eye"), "e", "حالة 5")
