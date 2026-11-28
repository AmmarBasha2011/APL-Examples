# مثال 31013 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع آخر عنصر
# words filter pal, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31013-words-pal-same-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar winter"), "radar", "حالة 2")
تأكد_يساوي(ف("lazy light loop garden eye moon"), "eye", "حالة 3")
تأكد_يساوي(ف("rocket data the summer dog bridge code"), "", "حالة 4")
تأكد_يساوي(ف("orange tent level summer the night"), "level", "حالة 5")
