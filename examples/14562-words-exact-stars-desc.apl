# مثال 14562 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14562-words-exact-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest planet"), ["*planet*", "*forest*"], "حالة 2")
تأكد_يساوي(ف("yellow level banana tree"), ["*yellow*", "*banana*"], "حالة 3")
تأكد_يساوي(ف("orange dog silver window code market lazy loop"), ["*window*", "*silver*", "*orange*", "*market*"], "حالة 4")
تأكد_يساوي(ف("the light orange dog window star lazy apple"), ["*window*", "*orange*"], "حالة 5")
