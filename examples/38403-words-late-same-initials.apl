# مثال 38403 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter late, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38403-words-late-same-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket brown"), "r", "حالة 2")
تأكد_يساوي(ف("winter dog cloud loop"), "w", "حالة 3")
تأكد_يساوي(ف("level winter summer star radar orange silver"), "wssros", "حالة 4")
تأكد_يساوي(ف("level night lazy planet radar dog"), "npr", "حالة 5")
