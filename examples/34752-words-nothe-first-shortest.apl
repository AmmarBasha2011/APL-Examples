# مثال 34752 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع أقصر عنصر
# words filter nothe, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34752-words-nothe-first-shortest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox"), "f", "حالة 2")
تأكد_يساوي(ف("code orange code the ocean light"), "c", "حالة 3")
تأكد_يساوي(ف("river code eye light purple quick dog tent"), "r", "حالة 4")
تأكد_يساوي(ف("tent fox ocean summer item summer quick lazy"), "t", "حالة 5")
