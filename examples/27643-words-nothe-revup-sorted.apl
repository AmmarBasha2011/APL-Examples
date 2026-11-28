# مثال 27643 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter nothe, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27643-words-nothe-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), ["SPMUJ"], "حالة 2")
تأكد_يساوي(ف("noon planet garden kayak fox jumps"), ["KAYAK", "NEDRAG", "NOON", "SPMUJ", "TENALP", "XOF"], "حالة 3")
تأكد_يساوي(ف("lazy dog cloud orange ocean garden"), ["DUOLC", "EGNARO", "GOD", "NAECO", "NEDRAG", "YZAL"], "حالة 4")
تأكد_يساوي(ف("eye radar garden rocket jumps lazy winter"), ["EYE", "NEDRAG", "RADAR", "RETNIW", "SPMUJ", "TEKCOR", "YZAL"], "حالة 5")
