# مثال 8278 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة
# words filter evlen, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8278-words-evlen-tag-initials.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "l", "حالة 2")
تأكد_يساوي(ف("list yellow winter light dog code"), "lywc", "حالة 3")
تأكد_يساوي(ف("kayak apple silver garden over over tent"), "sgoot", "حالة 4")
تأكد_يساوي(ف("star over yellow kayak winter planet cloud list"), "soywpl", "حالة 5")
