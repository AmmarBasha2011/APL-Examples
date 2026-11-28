# مثال 35010 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أقصر عنصر
# words filter nothe, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35010-words-nothe-last-shortest.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the"), "", "حالة 2")
تأكد_يساوي(ف("rocket the the rocket silver tree"), "t", "حالة 3")
تأكد_يساوي(ف("brown cloud orange market summer the banana level"), "n", "حالة 4")
تأكد_يساوي(ف("the stone level fox apple star silver"), "e", "حالة 5")
