# مثال 34754 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34754-words-vend-revup-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["EYE"], "حالة 2")
تأكد_يساوي(ف("tree fox item noon"), ["EERT"], "حالة 3")
تأكد_يساوي(ف("night kayak data over planet silver market"), ["ATAD"], "حالة 4")
تأكد_يساوي(ف("forest garden noon banana quick market fox"), ["ANANAB"], "حالة 5")
