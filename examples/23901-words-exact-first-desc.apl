# مثال 23901 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23901-words-exact-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code market rocket"), ["r", "m"], "حالة 2")
تأكد_يساوي(ف("the bridge level market banana"), ["m", "b", "b"], "حالة 3")
تأكد_يساوي(ف("river pencil item cloud lazy stone radar"), ["p"], "حالة 4")
تأكد_يساوي(ف("tent winter tree forest the quick garden radar"), ["w", "g", "f"], "حالة 5")
