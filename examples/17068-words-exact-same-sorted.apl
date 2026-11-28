# مثال 17068 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter exact, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17068-words-exact-same-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level kayak level"), ["kayak", "level", "level"], "حالة 2")
تأكد_يساوي(ف("banana stone radar yellow"), ["radar", "stone"], "حالة 3")
تأكد_يساوي(ف("window lazy tent cloud ocean"), ["cloud", "ocean"], "حالة 4")
تأكد_يساوي(ف("banana tree stone rocket market list tree"), ["stone"], "حالة 5")
