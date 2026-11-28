# مثال 47309 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع أطول عنصر
# words filter short, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47309-words-short-same-longest.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon item"), "moon", "حالة 2")
تأكد_يساوي(ف("level river the tree"), "tree", "حالة 3")
تأكد_يساوي(ف("ocean level dog kayak lazy code"), "lazy", "حالة 4")
تأكد_يساوي(ف("tent silver over orange market list the planet cloud"), "tent", "حالة 5")
