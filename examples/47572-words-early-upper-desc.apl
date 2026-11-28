# مثال 47572 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter early, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47572-words-early-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple light list"), ["LIST", "LIGHT", "APPLE"], "حالة 2")
تأكد_يساوي(ف("kayak planet apple rocket planet"), ["KAYAK", "APPLE"], "حالة 3")
تأكد_يساوي(ف("purple loop dog cloud purple river"), ["LOOP", "DOG", "CLOUD"], "حالة 4")
تأكد_يساوي(ف("river apple banana yellow noon level dog level yellow"), ["LEVEL", "LEVEL", "DOG", "BANANA", "APPLE"], "حالة 5")
