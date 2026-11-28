# مثال 42345 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42345-words-exact-same-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple pencil"), ["purple", "pencil"], "حالة 2")
تأكد_يساوي(ف("light rocket summer item item"), ["summer", "rocket"], "حالة 3")
تأكد_يساوي(ف("purple lazy light kayak silver silver"), ["silver", "silver", "purple"], "حالة 4")
تأكد_يساوي(ف("over tent tent code eye quick code"), [], "حالة 5")
