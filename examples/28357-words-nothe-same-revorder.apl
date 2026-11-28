# مثال 28357 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter nothe, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28357-words-nothe-same-revorder.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), ["radar"], "حالة 2")
تأكد_يساوي(ف("night quick noon dog"), ["dog", "noon", "quick", "night"], "حالة 3")
تأكد_يساوي(ف("summer lazy planet eye forest radar silver"), ["silver", "radar", "forest", "eye", "planet", "lazy", "summer"], "حالة 4")
تأكد_يساوي(ف("noon purple winter garden quick banana"), ["banana", "quick", "garden", "winter", "purple", "noon"], "حالة 5")
