# مثال 9438 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال
# words filter early, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9438-words-early-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket apple tent"), 5, "حالة 2")
تأكد_يساوي(ف("jumps apple yellow river river tree"), 10, "حالة 3")
تأكد_يساوي(ف("tent forest light tree market"), 11, "حالة 4")
تأكد_يساوي(ف("yellow orange fox rocket market fox cloud"), 11, "حالة 5")
