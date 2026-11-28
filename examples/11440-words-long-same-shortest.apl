# مثال 11440 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة كما هي، ونطلع أقصر عنصر
# words filter long, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11440-words-long-same-shortest.apl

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
    لو طول(w) > 4:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar market moon"), "radar", "حالة 2")
تأكد_يساوي(ف("item planet cloud code market"), "cloud", "حالة 3")
تأكد_يساوي(ف("loop silver lazy loop rocket level"), "level", "حالة 4")
تأكد_يساوي(ف("market jumps winter garden purple market jumps moon"), "jumps", "حالة 5")
