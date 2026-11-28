# مثال 19014 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع أطول عنصر
# words filter evlen, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19014-words-evlen-cap-longest.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "Pencil", "حالة 2")
تأكد_يساوي(ف("level over pencil river river"), "Pencil", "حالة 3")
تأكد_يساوي(ف("light kayak window code garden the yellow stone"), "Window", "حالة 4")
تأكد_يساوي(ف("the market pencil ocean orange noon river night"), "Market", "حالة 5")
