# مثال 14626 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14626-words-nothe-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest brown lazy"), ["la", "fo", "br"], "حالة 2")
تأكد_يساوي(ف("market quick radar rocket banana apple"), ["ro", "ra", "qu", "ma", "ba", "ap"], "حالة 3")
تأكد_يساوي(ف("window noon eye item code banana jumps"), ["wi", "no", "ju", "it", "ey", "co", "ba"], "حالة 4")
تأكد_يساوي(ف("apple over rocket banana data stone code tree"), ["tr", "st", "ro", "ov", "da", "co", "ba", "ap"], "حالة 5")
