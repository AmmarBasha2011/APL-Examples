# مثال 11227 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر
# words filter nothe, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11227-words-nothe-stars-longest.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "*eye*", "حالة 2")
تأكد_يساوي(ف("bridge rocket planet loop"), "*bridge*", "حالة 3")
تأكد_يساوي(ف("over cloud planet pencil market lazy window"), "*planet*", "حالة 4")
تأكد_يساوي(ف("stone silver eye eye window level ocean jumps"), "*silver*", "حالة 5")
