# مثال 33965 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter short, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33965-words-short-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), ["cloud"], "حالة 2")
تأكد_يساوي(ف("window kayak kayak eye bridge"), ["eye", "kayak", "kayak"], "حالة 3")
تأكد_يساوي(ف("item orange bridge the star"), ["star", "the", "item"], "حالة 4")
تأكد_يساوي(ف("radar purple code purple night river banana the"), ["the", "river", "night", "code", "radar"], "حالة 5")
