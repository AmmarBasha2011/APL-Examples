# مثال 46869 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter nothe, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46869-words-nothe-last-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code dog planet"), "egt", "حالة 2")
تأكد_يساوي(ف("loop purple the pencil"), "pel", "حالة 3")
تأكد_يساوي(ف("over ocean market cloud night"), "rntdt", "حالة 4")
تأكد_يساوي(ف("lazy ocean yellow tent code star data"), "ynwtera", "حالة 5")
