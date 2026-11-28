# مثال 37492 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter long, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37492-words-long-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), [], "حالة 2")
تأكد_يساوي(ف("noon winter code tent lazy"), ["winter"], "حالة 3")
تأكد_يساوي(ف("level loop orange tree apple the"), ["orange"], "حالة 4")
تأكد_يساوي(ف("ocean eye winter rocket purple quick"), ["winter", "rocket", "purple"], "حالة 5")
