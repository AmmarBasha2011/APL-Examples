# مثال 41806 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41806-words-nothe-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("kayak light the purple light window"), ["WODNIW", "THGIL", "THGIL", "KAYAK", "ELPRUP"], "حالة 3")
تأكد_يساوي(ف("winter radar light item market code planet"), ["THGIL", "TENALP", "TEKRAM", "RETNIW", "RADAR", "METI", "EDOC"], "حالة 4")
تأكد_يساوي(ف("dog planet dog cloud loop over"), ["TENALP", "REVO", "POOL", "GOD", "GOD", "DUOLC"], "حالة 5")
