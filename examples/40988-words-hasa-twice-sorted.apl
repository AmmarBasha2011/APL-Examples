# مثال 40988 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter hasa, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40988-words-hasa-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), [], "حالة 2")
تأكد_يساوي(ف("quick data banana orange planet"), ["bananabanana", "datadata", "orangeorange", "planetplanet"], "حالة 3")
تأكد_يساوي(ف("stone star eye window garden rocket summer purple"), ["gardengarden", "starstar"], "حالة 4")
تأكد_يساوي(ف("ocean banana jumps silver over summer bridge dog star"), ["bananabanana", "oceanocean", "starstar"], "حالة 5")
