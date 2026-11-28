# مثال 7668 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter evlen, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7668-words-evlen-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["y"], "حالة 2")
تأكد_يساوي(ف("over moon banana winter"), ["b", "m", "o", "w"], "حالة 3")
تأكد_يساوي(ف("jumps window level cloud garden tree planet level"), ["g", "p", "t", "w"], "حالة 4")
تأكد_يساوي(ف("stone moon purple orange orange list fox night code"), ["c", "l", "m", "o", "o", "p"], "حالة 5")
