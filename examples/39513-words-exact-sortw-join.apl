# مثال 39513 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter exact, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39513-words-exact-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "", "حالة 2")
تأكد_يساوي(ف("silver purple light kayak night"), "", "حالة 3")
تأكد_يساوي(ف("fox garden code ocean the forest silver kayak"), "cdeo", "حالة 4")
تأكد_يساوي(ف("list moon the market radar tree cloud"), "ilst mnoo eert", "حالة 5")
