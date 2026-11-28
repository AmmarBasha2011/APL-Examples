# مثال 41755 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter short, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41755-words-short-upper-desc.apl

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
    لو طول(w) < 5:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), [], "حالة 2")
تأكد_يساوي(ف("planet list ocean ocean stone purple"), ["LIST"], "حالة 3")
تأكد_يساوي(ف("market window stone silver moon light quick cloud"), ["MOON"], "حالة 4")
تأكد_يساوي(ف("tent brown jumps river winter planet pencil noon"), ["TENT", "NOON"], "حالة 5")
