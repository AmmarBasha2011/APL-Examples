# مثال 20342 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي العكسي
# words filter early, map len, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20342-words-early-len-desc.apl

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
      r.أضف(str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night star silver"), [], "حالة 2")
تأكد_يساوي(ف("moon planet light night silver"), ["5"], "حالة 3")
تأكد_يساوي(ف("forest moon forest code pencil forest orange"), ["6", "6", "6", "4"], "حالة 4")
تأكد_يساوي(ف("moon kayak dog loop window light forest"), ["6", "5", "5", "4", "3"], "حالة 5")
