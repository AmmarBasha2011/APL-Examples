# مثال 30163 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع أطول عنصر
# words filter evlen, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30163-words-evlen-first-longest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "", "حالة 2")
تأكد_يساوي(ف("market river lazy rocket"), "m", "حالة 3")
تأكد_يساوي(ف("window silver night ocean winter noon lazy quick"), "w", "حالة 4")
تأكد_يساوي(ف("tree loop pencil pencil yellow kayak radar star winter"), "t", "حالة 5")
