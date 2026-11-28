# مثال 34384 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter early, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34384-words-early-cap-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), ["Fox"], "حالة 2")
تأكد_يساوي(ف("jumps winter loop radar"), ["Loop", "Jumps"], "حالة 3")
تأكد_يساوي(ف("loop tree purple ocean kayak apple"), ["Loop", "Kayak", "Apple"], "حالة 4")
تأكد_يساوي(ف("stone purple forest cloud ocean stone lazy dog quick"), ["Lazy", "Forest", "Dog", "Cloud"], "حالة 5")
