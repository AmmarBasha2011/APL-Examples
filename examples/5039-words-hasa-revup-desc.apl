# مثال 5039 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5039-words-hasa-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon orange list"), ["EGNARO"], "حالة 2")
تأكد_يساوي(ف("kayak cloud night market"), ["TEKRAM", "KAYAK"], "حالة 3")
تأكد_يساوي(ف("planet orange window kayak the"), ["TENALP", "KAYAK", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("lazy river star data dog data winter eye"), ["YZAL", "RATS", "ATAD", "ATAD"], "حالة 5")
