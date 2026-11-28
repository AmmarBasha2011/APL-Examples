# مثال 39315 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter late, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39315-words-late-cap-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy the"), ["The"], "حالة 2")
تأكد_يساوي(ف("bridge planet brown noon eye market"), ["Planet", "Noon", "Market"], "حالة 3")
تأكد_يساوي(ف("purple apple silver river brown market"), ["Silver", "River", "Purple", "Market"], "حالة 4")
تأكد_يساوي(ف("list pencil winter noon data item planet"), ["Winter", "Planet", "Pencil", "Noon"], "حالة 5")
