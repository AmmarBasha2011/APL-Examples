# مثال 11521 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter pal, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11521-words-pal-same-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree planet noon"), "noon", "حالة 2")
تأكد_يساوي(ف("cloud kayak radar star orange"), "kayak radar", "حالة 3")
تأكد_يساوي(ف("lazy banana code tent star"), "", "حالة 4")
تأكد_يساوي(ف("orange rocket banana star apple purple stone"), "", "حالة 5")
