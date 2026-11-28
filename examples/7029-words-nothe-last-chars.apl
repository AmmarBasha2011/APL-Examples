# مثال 7029 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع مجموع الأطوال
# words filter nothe, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7029-words-nothe-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop loop kayak"), 3, "حالة 2")
تأكد_يساوي(ف("silver cloud bridge the"), 3, "حالة 3")
تأكد_يساوي(ف("bridge the star orange lazy fox silver dog"), 7, "حالة 4")
تأكد_يساوي(ف("level moon dog eye ocean stone yellow"), 7, "حالة 5")
