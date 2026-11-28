# مثال 17317 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع آخر عنصر
# words filter exact, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17317-words-exact-two-last.apl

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
    لو طول(w) == 4:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick moon bridge"), "mo", "حالة 2")
تأكد_يساوي(ف("orange window winter level"), "", "حالة 3")
تأكد_يساوي(ف("dog summer rocket pencil river stone summer"), "", "حالة 4")
تأكد_يساوي(ف("window banana river fox winter item purple"), "it", "حالة 5")
