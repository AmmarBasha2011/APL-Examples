# مثال 39726 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter long, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39726-words-long-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow code river"), "yr", "حالة 2")
تأكد_يساوي(ف("data rocket kayak the code"), "rk", "حالة 3")
تأكد_يساوي(ف("rocket tent window window star orange"), "rwwo", "حالة 4")
تأكد_يساوي(ف("fox stone level kayak garden moon"), "slkg", "حالة 5")
