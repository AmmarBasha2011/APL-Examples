# مثال 39913 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الحروف الأولى مدموجة
# words filter exact, map stars, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39913-words-exact-stars-initials.apl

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
    لو طول(w) == 5:
      r.أضف("*" + w + "*")
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river"), "*", "حالة 2")
تأكد_يساوي(ف("orange star apple window silver"), "*", "حالة 3")
تأكد_يساوي(ف("river radar garden yellow brown eye summer ocean"), "****", "حالة 4")
تأكد_يساوي(ف("code lazy brown loop pencil level stone over tree"), "***", "حالة 5")
