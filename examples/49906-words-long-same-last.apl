# مثال 49906 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة كما هي، ونطلع آخر عنصر
# words filter long, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49906-words-long-same-last.apl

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
    لو طول(w) > 4:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange purple"), "purple", "حالة 2")
تأكد_يساوي(ف("loop window orange planet level planet"), "planet", "حالة 3")
تأكد_يساوي(ف("moon banana bridge pencil pencil ocean"), "ocean", "حالة 4")
تأكد_يساوي(ف("window fox summer banana forest orange garden tent"), "garden", "حالة 5")
