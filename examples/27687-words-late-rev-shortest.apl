# مثال 27687 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter late, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27687-words-late-rev-shortest.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps dog"), "", "حالة 2")
تأكد_يساوي(ف("rocket jumps lazy star tent"), "rats", "حالة 3")
تأكد_يساوي(ف("kayak the banana code silver"), "eht", "حالة 4")
تأكد_يساوي(ف("rocket purple silver stone tent window dog ocean window"), "tnet", "حالة 5")
