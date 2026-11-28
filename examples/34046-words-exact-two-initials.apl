# مثال 34046 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter exact, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34046-words-exact-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level tree orange"), "l", "حالة 2")
تأكد_يساوي(ف("quick over kayak level"), "qkl", "حالة 3")
تأكد_يساوي(ف("fox planet radar kayak banana moon ocean moon"), "rko", "حالة 4")
تأكد_يساوي(ف("forest yellow lazy noon market river"), "r", "حالة 5")
