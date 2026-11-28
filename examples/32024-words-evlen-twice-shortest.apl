# مثال 32024 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أقصر عنصر
# words filter evlen, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32024-words-evlen-twice-shortest.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "codecode", "حالة 2")
تأكد_يساوي(ف("level apple item ocean eye purple"), "itemitem", "حالة 3")
تأكد_يساوي(ف("code radar over fox tree purple window"), "codecode", "حالة 4")
تأكد_يساوي(ف("jumps apple cloud banana radar level night silver quick"), "bananabanana", "حالة 5")
