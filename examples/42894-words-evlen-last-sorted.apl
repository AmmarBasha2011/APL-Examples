# مثال 42894 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter evlen, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42894-words-evlen-last-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("winter dog ocean tent"), ["r", "t"], "حالة 3")
تأكد_يساوي(ف("lazy bridge apple pencil yellow night"), ["e", "l", "w", "y"], "حالة 4")
تأكد_يساوي(ف("market item summer orange brown code noon brown"), ["e", "e", "m", "n", "r", "t"], "حالة 5")
