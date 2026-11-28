# مثال 35647 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر
# words filter nothe, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35647-words-nothe-sortw-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon river"), "nnoo", "حالة 2")
تأكد_يساوي(ف("radar banana night brown list"), "ilst", "حالة 3")
تأكد_يساوي(ف("level light winter cloud pencil silver quick"), "eellv", "حالة 4")
تأكد_يساوي(ف("quick noon ocean lazy tree tent"), "nnoo", "حالة 5")
