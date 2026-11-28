# مثال 15610 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أقصر عنصر
# words filter hasa, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15610-words-hasa-first-shortest.apl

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
    لو "a" في w:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow data"), "d", "حالة 2")
تأكد_يساوي(ف("silver rocket data garden item"), "d", "حالة 3")
تأكد_يساوي(ف("planet silver dog winter river pencil"), "p", "حالة 4")
تأكد_يساوي(ف("garden the tent kayak item yellow banana planet"), "g", "حالة 5")
