# مثال 28819 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أطول عنصر
# words filter nothe, map sortw, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28819-words-nothe-sortw-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil tree the"), "ceilnp", "حالة 2")
تأكد_يساوي(ف("tree item winter yellow"), "einrtw", "حالة 3")
تأكد_يساوي(ف("garden fox data tent kayak banana the"), "adegnr", "حالة 4")
تأكد_يساوي(ف("moon night quick night tree tent noon"), "ghint", "حالة 5")
