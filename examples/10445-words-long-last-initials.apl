# مثال 10445 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter long, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10445-words-long-last-initials.apl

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
    لو طول(w) > 3:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver fox"), "r", "حالة 2")
تأكد_يساوي(ف("ocean radar rocket eye"), "nrt", "حالة 3")
تأكد_يساوي(ف("river tent moon rocket list bridge river"), "rtntter", "حالة 4")
تأكد_يساوي(ف("lazy star the rocket loop over stone garden level"), "yrtprenl", "حالة 5")
