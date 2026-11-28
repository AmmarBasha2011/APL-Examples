# مثال 20173 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter late, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20173-words-late-same-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), ["purple"], "حالة 2")
تأكد_يساوي(ف("lazy kayak bridge winter pencil data"), ["winter", "pencil"], "حالة 3")
تأكد_يساوي(ف("lazy fox orange eye kayak rocket tree"), ["tree", "rocket", "orange"], "حالة 4")
تأكد_يساوي(ف("jumps apple moon list brown noon star eye"), ["star", "noon", "moon"], "حالة 5")
