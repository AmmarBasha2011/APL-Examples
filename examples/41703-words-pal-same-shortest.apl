# مثال 41703 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع أقصر عنصر
# words filter pal, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41703-words-pal-same-shortest.apl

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
    لو w == w[::-1]:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud window tent"), "", "حالة 2")
تأكد_يساوي(ف("data loop silver jumps eye silver"), "eye", "حالة 3")
تأكد_يساوي(ف("item market the light yellow silver tree"), "", "حالة 4")
تأكد_يساوي(ف("forest lazy dog yellow level market data quick lazy"), "level", "حالة 5")
