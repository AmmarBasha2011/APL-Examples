# مثال 39108 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أطول عنصر
# words filter nothe, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39108-words-nothe-same-longest.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "pencil", "حالة 2")
تأكد_يساوي(ف("planet level banana tent"), "planet", "حالة 3")
تأكد_يساوي(ف("planet window night forest river list silver"), "planet", "حالة 4")
تأكد_يساوي(ف("forest yellow summer loop summer loop star dog"), "forest", "حالة 5")
