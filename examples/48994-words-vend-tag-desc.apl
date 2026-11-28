# مثال 48994 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48994-words-vend-tag-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list window quick"), [], "حالة 2")
تأكد_يساوي(ف("data fox quick tent"), ["d4"], "حالة 3")
تأكد_يساوي(ف("lazy apple eye silver tree market silver cloud"), ["t4", "e3", "a5"], "حالة 4")
تأكد_يساوي(ف("apple fox purple summer quick market brown"), ["p6", "a5"], "حالة 5")
