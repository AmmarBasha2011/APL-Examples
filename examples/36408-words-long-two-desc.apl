# مثال 36408 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter long, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36408-words-long-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), [], "حالة 2")
تأكد_يساوي(ف("fox planet pencil forest"), ["pl", "pe", "fo"], "حالة 3")
تأكد_يساوي(ف("kayak star tree over ocean pencil garden eye"), ["pe", "ga"], "حالة 4")
تأكد_يساوي(ف("garden cloud cloud moon stone rocket forest"), ["ro", "ga", "fo"], "حالة 5")
