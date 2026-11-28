# مثال 5232 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع أقصر عنصر
# words filter evlen, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5232-words-evlen-same-shortest.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon"), "noon", "حالة 2")
تأكد_يساوي(ف("eye winter list market garden"), "list", "حالة 3")
تأكد_يساوي(ف("fox kayak bridge banana river forest bridge cloud"), "bridge", "حالة 4")
تأكد_يساوي(ف("lazy over planet cloud brown pencil tree"), "lazy", "حالة 5")
