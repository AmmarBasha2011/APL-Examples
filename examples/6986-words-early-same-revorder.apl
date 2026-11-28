# مثال 6986 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter early, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6986-words-early-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["item"], "حالة 2")
تأكد_يساوي(ف("kayak winter loop moon purple"), ["loop", "kayak"], "حالة 3")
تأكد_يساوي(ف("brown cloud ocean apple radar"), ["apple", "cloud", "brown"], "حالة 4")
تأكد_يساوي(ف("apple over lazy stone ocean over yellow stone brown"), ["brown", "lazy", "apple"], "حالة 5")
