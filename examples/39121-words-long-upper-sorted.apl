# مثال 39121 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter long, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39121-words-long-upper-sorted.apl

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
    لو طول(w) > 5:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), ["WINDOW"], "حالة 2")
تأكد_يساوي(ف("moon planet lazy rocket"), ["PLANET", "ROCKET"], "حالة 3")
تأكد_يساوي(ف("banana apple orange data tree"), ["BANANA", "ORANGE"], "حالة 4")
تأكد_يساوي(ف("stone star yellow purple kayak summer market data"), ["MARKET", "PURPLE", "SUMMER", "YELLOW"], "حالة 5")
