# مثال 29722 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter late, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29722-words-late-two-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night dog"), "n", "حالة 2")
تأكد_يساوي(ف("over pencil light noon garden brown"), "opn", "حالة 3")
تأكد_يساوي(ف("level noon brown tent planet silver market forest"), "ntpsm", "حالة 4")
تأكد_يساوي(ف("river planet garden river garden moon kayak"), "rprm", "حالة 5")
