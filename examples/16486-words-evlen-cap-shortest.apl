# مثال 16486 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر
# words filter evlen, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16486-words-evlen-cap-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown pencil window"), "Pencil", "حالة 2")
تأكد_يساوي(ف("ocean radar quick kayak"), "", "حالة 3")
تأكد_يساوي(ف("orange window garden tent planet"), "Tent", "حالة 4")
تأكد_يساوي(ف("light night orange cloud banana noon"), "Noon", "حالة 5")
