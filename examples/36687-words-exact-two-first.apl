# مثال 36687 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرفين، ونطلع أول عنصر
# words filter exact, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36687-words-exact-two-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree the"), "", "حالة 2")
تأكد_يساوي(ف("stone item apple quick ocean fox"), "st", "حالة 3")
تأكد_يساوي(ف("level yellow radar purple apple winter"), "le", "حالة 4")
تأكد_يساوي(ف("planet data moon kayak apple pencil dog forest"), "ka", "حالة 5")
