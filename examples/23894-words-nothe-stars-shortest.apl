# مثال 23894 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر
# words filter nothe, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23894-words-nothe-stars-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon purple"), "*moon*", "حالة 2")
تأكد_يساوي(ف("data star silver stone the stone"), "*data*", "حالة 3")
تأكد_يساوي(ف("silver brown planet yellow the purple"), "*brown*", "حالة 4")
تأكد_يساوي(ف("bridge river purple loop window rocket orange night garden"), "*loop*", "حالة 5")
