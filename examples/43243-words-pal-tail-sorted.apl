# مثال 43243 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter pal, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43243-words-pal-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak jumps"), ["ayak"], "حالة 2")
تأكد_يساوي(ف("moon fox radar silver data"), ["adar"], "حالة 3")
تأكد_يساوي(ف("tree summer orange yellow market tree market"), [], "حالة 4")
تأكد_يساوي(ف("purple night level dog loop river rocket loop"), ["evel"], "حالة 5")
