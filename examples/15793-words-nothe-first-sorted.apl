# مثال 15793 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter nothe, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15793-words-nothe-first-sorted.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver river"), ["r", "s"], "حالة 2")
تأكد_يساوي(ف("window summer item over tent market"), ["i", "m", "o", "s", "t", "w"], "حالة 3")
تأكد_يساوي(ف("tent summer jumps jumps tent code forest"), ["c", "f", "j", "j", "s", "t", "t"], "حالة 4")
تأكد_يساوي(ف("light brown code night eye ocean rocket"), ["b", "c", "e", "l", "n", "o", "r"], "حالة 5")
