# مثال 35132 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter uniq, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35132-words-uniq-first-initials.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown item"), "bi", "حالة 2")
تأكد_يساوي(ف("purple kayak window brown planet"), "bp", "حالة 3")
تأكد_يساوي(ف("tent silver yellow purple quick garden apple quick"), "sqgq", "حالة 4")
تأكد_يساوي(ف("pencil noon rocket bridge fox pencil night"), "prbfpn", "حالة 5")
