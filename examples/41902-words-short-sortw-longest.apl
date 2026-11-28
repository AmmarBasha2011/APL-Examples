# مثال 41902 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع أطول عنصر
# words filter short, map sortw, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41902-words-short-sortw-longest.apl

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
    لو طول(w) < 5:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "", "حالة 2")
تأكد_يساوي(ف("bridge pencil list pencil"), "ilst", "حالة 3")
تأكد_يساوي(ف("yellow dog garden level item"), "eimt", "حالة 4")
تأكد_يساوي(ف("river tent garden night banana level fox cloud night"), "entt", "حالة 5")
