# مثال 22786 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter early, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22786-words-early-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "", "حالة 2")
تأكد_يساوي(ف("stone planet orange night market"), "", "حالة 3")
تأكد_يساوي(ف("tree data bridge cloud quick level banana"), "dbclb", "حالة 4")
تأكد_يساوي(ف("night lazy code code purple lazy cloud winter"), "lcclc", "حالة 5")
