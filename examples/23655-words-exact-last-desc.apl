# مثال 23655 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23655-words-exact-last-desc.apl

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
    لو طول(w) == 4:
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox summer window"), [], "حالة 2")
تأكد_يساوي(ف("jumps lazy rocket garden river"), ["y"], "حالة 3")
تأكد_يساوي(ف("ocean dog river tree bridge forest"), ["e"], "حالة 4")
تأكد_يساوي(ف("loop yellow silver level forest yellow river tent silver"), ["t", "p"], "حالة 5")
