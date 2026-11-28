# مثال 42160 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter pal, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42160-words-pal-stars-desc.apl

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
    لو w == w[::-1]:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("lazy data tent quick level the"), ["*level*"], "حالة 3")
تأكد_يساوي(ف("purple rocket kayak light tent pencil"), ["*kayak*"], "حالة 4")
تأكد_يساوي(ف("yellow level tent eye brown garden list"), ["*level*", "*eye*"], "حالة 5")
