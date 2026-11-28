# مثال 13236 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13236-words-nothe-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night orange"), ["o", "n"], "حالة 2")
تأكد_يساوي(ف("radar pencil jumps star data"), ["s", "r", "p", "j", "d"], "حالة 3")
تأكد_يساوي(ف("forest forest over brown moon purple the moon"), ["p", "o", "m", "m", "f", "f", "b"], "حالة 4")
تأكد_يساوي(ف("loop dog loop cloud data purple brown"), ["p", "l", "l", "d", "d", "c", "b"], "حالة 5")
