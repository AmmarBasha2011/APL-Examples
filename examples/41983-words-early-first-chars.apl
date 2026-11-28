# مثال 41983 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع مجموع الأطوال
# words filter early, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41983-words-early-first-chars.apl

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
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick light market"), 1, "حالة 2")
تأكد_يساوي(ف("yellow brown fox eye"), 3, "حالة 3")
تأكد_يساوي(ف("moon garden silver banana market"), 2, "حالة 4")
تأكد_يساوي(ف("purple night forest planet ocean item orange moon stone"), 2, "حالة 5")
