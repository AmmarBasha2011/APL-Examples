# مثال 19298 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter pal, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19298-words-pal-revup-desc.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana window winter"), [], "حالة 2")
تأكد_يساوي(ف("radar tree radar window"), ["RADAR", "RADAR"], "حالة 3")
تأكد_يساوي(ف("banana pencil list bridge purple item noon kayak"), ["NOON", "KAYAK"], "حالة 4")
تأكد_يساوي(ف("item tree winter light bridge bridge purple dog forest"), [], "حالة 5")
