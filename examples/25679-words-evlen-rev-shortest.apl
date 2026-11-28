# مثال 25679 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter evlen, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25679-words-evlen-rev-shortest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge bridge bridge"), "egdirb", "حالة 2")
تأكد_يساوي(ف("loop night radar ocean orange"), "pool", "حالة 3")
تأكد_يساوي(ف("code star banana jumps silver"), "edoc", "حالة 4")
تأكد_يساوي(ف("the level kayak silver apple dog loop"), "pool", "حالة 5")
