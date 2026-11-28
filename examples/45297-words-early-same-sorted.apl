# مثال 45297 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter early, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45297-words-early-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night summer"), [], "حالة 2")
تأكد_يساوي(ف("forest planet ocean list data moon"), ["data", "forest", "list"], "حالة 3")
تأكد_يساوي(ف("code noon noon light eye garden rocket fox"), ["code", "eye", "fox", "garden", "light"], "حالة 4")
تأكد_يساوي(ف("list winter item orange the loop yellow planet"), ["item", "list", "loop"], "حالة 5")
