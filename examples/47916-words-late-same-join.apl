# مثال 47916 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter late, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47916-words-late-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden bridge code"), "", "حالة 2")
تأكد_يساوي(ف("loop window cloud light"), "window", "حالة 3")
تأكد_يساوي(ف("forest orange purple item silver garden"), "orange purple silver", "حالة 4")
تأكد_يساوي(ف("star loop noon the stone tent"), "star noon the stone tent", "حالة 5")
