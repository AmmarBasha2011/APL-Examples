# مثال 48575 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق آخر حرف، ونطلع مجموع الأطوال
# words filter short, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48575-words-short-last-chars.apl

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
    لو طول(w) < 5:
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak tree noon"), 2, "حالة 2")
تأكد_يساوي(ف("apple over dog window orange"), 2, "حالة 3")
تأكد_يساوي(ف("pencil banana garden yellow list window apple"), 1, "حالة 4")
تأكد_يساوي(ف("star bridge silver yellow summer yellow banana"), 1, "حالة 5")
