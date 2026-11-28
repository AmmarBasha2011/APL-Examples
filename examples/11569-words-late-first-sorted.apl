# مثال 11569 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter late, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11569-words-late-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter bridge"), ["w"], "حالة 2")
تأكد_يساوي(ف("quick loop garden tree"), ["q", "t"], "حالة 3")
تأكد_يساوي(ف("garden stone forest garden quick list kayak cloud"), ["q", "s"], "حالة 4")
تأكد_يساوي(ف("rocket silver cloud quick dog the"), ["q", "r", "s", "t"], "حالة 5")
