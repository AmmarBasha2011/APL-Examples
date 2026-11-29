# مثال 75357 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter pal, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/75357-words-pal-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon radar data"), ["r"], "حالة 2")
تأكد_يساوي(ف("eye apple window window rocket"), ["e"], "حالة 3")
تأكد_يساوي(ف("brown loop stone quick banana light"), [], "حالة 4")
تأكد_يساوي(ف("moon yellow summer quick winter night"), [], "حالة 5")
