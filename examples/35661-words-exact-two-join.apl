# مثال 35661 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter exact, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35661-words-exact-two-join.apl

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
    لو طول(w) == 4:
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "", "حالة 2")
تأكد_يساوي(ف("rocket noon jumps silver"), "no", "حالة 3")
تأكد_يساوي(ف("forest window planet garden banana"), "", "حالة 4")
تأكد_يساوي(ف("apple star summer data radar banana dog data yellow"), "st da da", "حالة 5")
