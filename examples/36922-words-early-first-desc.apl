# مثال 36922 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter early, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36922-words-early-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden river"), ["g"], "حالة 2")
تأكد_يساوي(ف("light over garden light noon code"), ["l", "l", "g", "c"], "حالة 3")
تأكد_يساوي(ف("cloud moon brown eye garden yellow summer noon"), ["g", "e", "c", "b"], "حالة 4")
تأكد_يساوي(ف("moon tree orange level night garden brown yellow planet"), ["l", "g", "b"], "حالة 5")
