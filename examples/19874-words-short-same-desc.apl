# مثال 19874 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter short, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19874-words-short-same-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("cloud banana winter garden radar pencil"), ["radar", "cloud"], "حالة 3")
تأكد_يساوي(ف("apple level purple lazy over quick dog"), ["quick", "over", "level", "lazy", "dog", "apple"], "حالة 4")
تأكد_يساوي(ف("bridge banana light lazy the summer silver pencil"), ["the", "light", "lazy"], "حالة 5")
