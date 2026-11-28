# مثال 20240 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20240-words-vend-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star orange"), ["Orange"], "حالة 2")
تأكد_يساوي(ف("lazy code fox loop silver dog"), ["Code"], "حالة 3")
تأكد_يساوي(ف("jumps level eye pencil cloud bridge brown data"), ["Eye", "Data", "Bridge"], "حالة 4")
تأكد_يساوي(ف("ocean ocean lazy orange cloud river stone"), ["Stone", "Orange"], "حالة 5")
