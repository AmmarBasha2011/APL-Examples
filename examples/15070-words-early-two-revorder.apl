# مثال 15070 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter early, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15070-words-early-two-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter"), [], "حالة 2")
تأكد_يساوي(ف("garden purple market forest item banana"), ["ba", "it", "fo", "ga"], "حالة 3")
تأكد_يساوي(ف("cloud lazy loop yellow brown garden apple"), ["ap", "ga", "br", "lo", "la", "cl"], "حالة 4")
تأكد_يساوي(ف("loop orange cloud river over code night kayak"), ["ka", "co", "cl", "lo"], "حالة 5")
