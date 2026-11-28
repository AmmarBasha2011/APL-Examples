# مثال 35789 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter nothe, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35789-words-nothe-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), ["n"], "حالة 2")
تأكد_يساوي(ف("silver summer eye data brown"), ["a", "e", "n", "r", "r"], "حالة 3")
تأكد_يساوي(ف("item banana pencil star brown code forest"), ["a", "e", "l", "m", "n", "r", "t"], "حالة 4")
تأكد_يساوي(ف("tree garden item forest purple star moon"), ["e", "e", "m", "n", "n", "r", "t"], "حالة 5")
