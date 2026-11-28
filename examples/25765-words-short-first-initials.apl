# مثال 25765 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter short, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25765-words-short-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree item brown"), "ti", "حالة 2")
تأكد_يساوي(ف("fox river summer rocket cloud"), "f", "حالة 3")
تأكد_يساوي(ف("quick apple lazy ocean data level yellow market"), "ld", "حالة 4")
تأكد_يساوي(ف("dog planet tree banana apple star eye night"), "dtse", "حالة 5")
