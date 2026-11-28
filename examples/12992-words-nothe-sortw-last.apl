# مثال 12992 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر
# words filter nothe, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12992-words-nothe-sortw-last.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak market tree"), "eert", "حالة 2")
تأكد_يساوي(ف("orange kayak brown banana jumps loop"), "loop", "حالة 3")
تأكد_يساوي(ف("noon code ocean the dog"), "dgo", "حالة 4")
تأكد_يساوي(ف("apple purple river the planet eye winter"), "einrtw", "حالة 5")
