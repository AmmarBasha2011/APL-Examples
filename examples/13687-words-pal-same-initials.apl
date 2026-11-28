# مثال 13687 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter pal, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13687-words-pal-same-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night bridge fox"), "", "حالة 2")
تأكد_يساوي(ف("garden rocket night radar brown jumps"), "r", "حالة 3")
تأكد_يساوي(ف("noon quick night yellow river"), "n", "حالة 4")
تأكد_يساوي(ف("pencil stone silver item forest code"), "", "حالة 5")
