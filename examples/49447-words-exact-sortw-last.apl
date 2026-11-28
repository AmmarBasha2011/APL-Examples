# مثال 49447 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر
# words filter exact, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49447-words-exact-sortw-last.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "einrtw", "حالة 2")
تأكد_يساوي(ف("market summer window stone over loop"), "dinoww", "حالة 3")
تأكد_يساوي(ف("code winter kayak noon moon dog"), "einrtw", "حالة 4")
تأكد_يساوي(ف("radar silver data river data banana night silver"), "eilrsv", "حالة 5")
