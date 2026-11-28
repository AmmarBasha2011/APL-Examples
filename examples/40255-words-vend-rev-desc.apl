# مثال 40255 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40255-words-vend-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code data tent"), ["edoc", "atad"], "حالة 2")
تأكد_يساوي(ف("moon data over stone level"), ["enots", "atad"], "حالة 3")
تأكد_يساوي(ف("stone list cloud purple market eye"), ["eye", "enots", "elprup"], "حالة 4")
تأكد_يساوي(ف("loop river rocket data yellow stone kayak tent"), ["enots", "atad"], "حالة 5")
