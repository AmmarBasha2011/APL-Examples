# مثال 29025 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال
# words filter pal, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29025-words-pal-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow list apple"), 0, "حالة 2")
تأكد_يساوي(ف("window market jumps orange radar night"), 5, "حالة 3")
تأكد_يساوي(ف("tent garden kayak pencil yellow night window over"), 5, "حالة 4")
تأكد_يساوي(ف("stone brown planet eye pencil yellow"), 3, "حالة 5")
