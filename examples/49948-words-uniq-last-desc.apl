# مثال 49948 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49948-words-uniq-last-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), [], "حالة 2")
تأكد_يساوي(ف("code the garden quick stone dog"), ["n", "k", "g", "e", "e", "e"], "حالة 3")
تأكد_يساوي(ف("kayak code river light the stone fox bridge"), ["x", "t", "e", "e", "e", "e"], "حالة 4")
تأكد_يساوي(ف("data code ocean planet orange code summer dog star"), ["t", "r", "n", "g", "e", "e", "e"], "حالة 5")
