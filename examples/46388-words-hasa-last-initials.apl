# مثال 46388 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter hasa, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46388-words-hasa-last-initials.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest planet rocket"), "t", "حالة 2")
تأكد_يساوي(ف("yellow night orange silver"), "e", "حالة 3")
تأكد_يساوي(ف("code lazy window pencil cloud yellow data noon"), "ya", "حالة 4")
تأكد_يساوي(ف("orange item rocket moon dog kayak"), "ek", "حالة 5")
