# مثال 32575 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter exact, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32575-words-exact-same-initials.apl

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
    لو طول(w) == 6:
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light code"), "", "حالة 2")
تأكد_يساوي(ف("moon rocket data summer jumps apple"), "rs", "حالة 3")
تأكد_يساوي(ف("level light rocket garden the summer market river"), "rgsm", "حالة 4")
تأكد_يساوي(ف("stone rocket level forest item star"), "rf", "حالة 5")
