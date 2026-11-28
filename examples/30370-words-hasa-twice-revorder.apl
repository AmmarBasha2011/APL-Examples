# مثال 30370 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter hasa, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30370-words-hasa-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean stone dog"), ["oceanocean"], "حالة 2")
تأكد_يساوي(ف("winter planet light banana planet"), ["planetplanet", "bananabanana", "planetplanet"], "حالة 3")
تأكد_يساوي(ف("brown star purple tree window"), ["starstar"], "حالة 4")
تأكد_يساوي(ف("item orange orange stone tent pencil silver forest"), ["orangeorange", "orangeorange"], "حالة 5")
