# مثال 42721 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter nothe, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42721-words-nothe-rev-shortest.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange quick"), "kciuq", "حالة 2")
تأكد_يساوي(ف("yellow the over cloud"), "revo", "حالة 3")
تأكد_يساوي(ف("rocket noon moon noon apple star banana banana"), "noon", "حالة 4")
تأكد_يساوي(ف("lazy silver radar rocket jumps forest kayak rocket"), "yzal", "حالة 5")
