# مثال 35005 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter early, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35005-words-early-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list moon"), ["ilst"], "حالة 2")
تأكد_يساوي(ف("quick river purple radar list"), ["ilst"], "حالة 3")
تأكد_يساوي(ف("cloud stone winter tree bridge yellow summer"), ["bdegir", "cdlou"], "حالة 4")
تأكد_يساوي(ف("summer noon purple purple level window quick the"), ["eellv"], "حالة 5")
