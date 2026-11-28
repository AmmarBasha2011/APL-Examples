# مثال 49705 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال
# words filter exact, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49705-words-exact-stars-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data garden"), 0, "حالة 2")
تأكد_يساوي(ف("eye list garden light jumps stone"), 21, "حالة 3")
تأكد_يساوي(ف("pencil loop pencil light moon cloud"), 14, "حالة 4")
تأكد_يساوي(ف("star loop radar night bridge the yellow light the"), 21, "حالة 5")
