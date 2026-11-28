# مثال 24231 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24231-words-nothe-last-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the loop"), ["p"], "حالة 2")
تأكد_يساوي(ف("planet winter quick banana tent yellow"), ["w", "t", "t", "r", "k", "a"], "حالة 3")
تأكد_يساوي(ف("moon over ocean yellow market"), ["w", "t", "r", "n", "n"], "حالة 4")
تأكد_يساوي(ف("purple list the rocket silver code apple list"), ["t", "t", "t", "r", "e", "e", "e"], "حالة 5")
