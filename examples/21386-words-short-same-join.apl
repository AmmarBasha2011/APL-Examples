# مثال 21386 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter short, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21386-words-short-same-join.apl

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
    لو طول(w) < 4:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud"), "", "حالة 2")
تأكد_يساوي(ف("yellow river orange silver brown pencil"), "", "حالة 3")
تأكد_يساوي(ف("purple silver garden fox data ocean"), "fox", "حالة 4")
تأكد_يساوي(ف("apple dog window planet radar forest yellow"), "dog", "حالة 5")
