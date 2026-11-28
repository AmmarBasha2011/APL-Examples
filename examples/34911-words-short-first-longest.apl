# مثال 34911 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق أول حرف، ونطلع أطول عنصر
# words filter short, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34911-words-short-first-longest.apl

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
    لو طول(w) < 4:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown ocean"), "", "حالة 2")
تأكد_يساوي(ف("star loop silver market list"), "", "حالة 3")
تأكد_يساوي(ف("purple banana summer apple loop noon fox dog"), "f", "حالة 4")
تأكد_يساوي(ف("yellow forest tree stone radar river dog"), "d", "حالة 5")
