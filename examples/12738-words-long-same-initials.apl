# مثال 12738 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة
# words filter long, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12738-words-long-same-initials.apl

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
    لو طول(w) > 3:
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet item silver"), "pis", "حالة 2")
تأكد_يساوي(ف("dog star level over"), "slo", "حالة 3")
تأكد_يساوي(ف("bridge loop eye winter list orange loop"), "blwlol", "حالة 4")
تأكد_يساوي(ف("code silver level the the pencil"), "cslp", "حالة 5")
