# مثال 33998 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال
# words filter long, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33998-words-long-same-chars.apl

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
    لو طول(w) > 5:
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the star orange"), 6, "حالة 2")
تأكد_يساوي(ف("fox the orange loop eye"), 6, "حالة 3")
تأكد_يساوي(ف("fox ocean stone orange lazy summer light"), 12, "حالة 4")
تأكد_يساوي(ف("rocket tent dog pencil garden tree level cloud"), 18, "حالة 5")
