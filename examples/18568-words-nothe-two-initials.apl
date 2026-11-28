# مثال 18568 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter nothe, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18568-words-nothe-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the star code"), "sc", "حالة 2")
تأكد_يساوي(ف("apple noon light light"), "anll", "حالة 3")
تأكد_يساوي(ف("lazy silver quick stone fox"), "lsqsf", "حالة 4")
تأكد_يساوي(ف("dog moon the orange cloud radar"), "dmocr", "حالة 5")
