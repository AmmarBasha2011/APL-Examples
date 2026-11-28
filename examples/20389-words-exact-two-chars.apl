# مثال 20389 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرفين، ونطلع مجموع الأطوال
# words filter exact, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20389-words-exact-two-chars.apl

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
    لو طول(w) == 6:
      r.أضف(w[:2])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree forest tent"), 2, "حالة 2")
تأكد_يساوي(ف("planet orange silver tree"), 6, "حالة 3")
تأكد_يساوي(ف("quick planet data lazy market star quick"), 4, "حالة 4")
تأكد_يساوي(ف("eye ocean brown code silver window market fox fox"), 6, "حالة 5")
