# مثال 39952 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع أول عنصر
# words filter early, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39952-words-early-first-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent lazy night"), "l", "حالة 2")
تأكد_يساوي(ف("window tent level forest"), "l", "حالة 3")
تأكد_يساوي(ف("quick list radar river lazy tree eye"), "l", "حالة 4")
تأكد_يساوي(ف("rocket market kayak moon dog noon summer noon yellow"), "k", "حالة 5")
