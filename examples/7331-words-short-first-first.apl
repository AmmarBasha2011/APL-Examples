# مثال 7331 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع أول عنصر
# words filter short, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7331-words-short-first-first.apl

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
    لو طول(w) < 6:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter the silver"), "t", "حالة 2")
تأكد_يساوي(ف("moon banana level item"), "m", "حالة 3")
تأكد_يساوي(ف("window bridge level level kayak planet"), "l", "حالة 4")
تأكد_يساوي(ف("the code level silver river code star orange silver"), "t", "حالة 5")
