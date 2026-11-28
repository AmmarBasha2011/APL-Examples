# مثال 24384 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter late, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24384-words-late-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list light item"), [], "حالة 2")
تأكد_يساوي(ف("jumps loop river fox river"), ["r", "r"], "حالة 3")
تأكد_يساوي(ف("silver tent forest star item planet lazy over"), ["t", "s", "s", "p", "o"], "حالة 4")
تأكد_يساوي(ف("kayak rocket the window night fox"), ["w", "t", "r", "n"], "حالة 5")
