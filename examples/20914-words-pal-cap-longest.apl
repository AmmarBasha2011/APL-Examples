# مثال 20914 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع أطول عنصر
# words filter pal, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20914-words-pal-cap-longest.apl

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
    لو w == w[::-1]:
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window night moon"), "", "حالة 2")
تأكد_يساوي(ف("jumps the summer stone window lazy"), "", "حالة 3")
تأكد_يساوي(ف("list dog tree summer radar"), "Radar", "حالة 4")
تأكد_يساوي(ف("tree level banana eye radar ocean summer quick tree"), "Level", "حالة 5")
