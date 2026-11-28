# مثال 28736 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter evlen, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28736-words-evlen-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest data code"), ["code", "data", "forest"], "حالة 2")
تأكد_يساوي(ف("garden level planet pencil kayak yellow"), ["yellow", "pencil", "planet", "garden"], "حالة 3")
تأكد_يساوي(ف("star lazy tent loop planet tent"), ["tent", "planet", "loop", "tent", "lazy", "star"], "حالة 4")
تأكد_يساوي(ف("forest bridge market quick garden pencil"), ["pencil", "garden", "market", "bridge", "forest"], "حالة 5")
