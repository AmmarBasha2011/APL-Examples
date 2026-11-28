# مثال 8630 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter exact, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8630-words-exact-same-revorder.apl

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
    لو طول(w) == 3:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps dog"), ["dog"], "حالة 2")
تأكد_يساوي(ف("river the pencil winter star"), ["the"], "حالة 3")
تأكد_يساوي(ف("quick moon pencil night cloud orange"), [], "حالة 4")
تأكد_يساوي(ف("market tree tent noon tent orange data"), [], "حالة 5")
