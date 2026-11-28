# مثال 34326 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter exact, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34326-words-exact-same-join.apl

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
    لو طول(w) == 3:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana planet list"), "", "حالة 2")
تأكد_يساوي(ف("moon pencil level fox the"), "fox the", "حالة 3")
تأكد_يساوي(ف("night star tent apple eye kayak list night"), "eye", "حالة 4")
تأكد_يساوي(ف("data radar level cloud apple night moon"), "", "حالة 5")
