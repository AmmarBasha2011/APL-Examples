# مثال 37270 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter hasa, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37270-words-hasa-revup-sorted.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog brown light"), [], "حالة 2")
تأكد_يساوي(ف("planet ocean purple yellow the"), ["NAECO", "TENALP"], "حالة 3")
تأكد_يساوي(ف("window garden light winter river item"), ["NEDRAG"], "حالة 4")
تأكد_يساوي(ف("dog code dog river tent winter fox cloud orange"), ["EGNARO"], "حالة 5")
