# مثال 6427 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر
# words filter nothe, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6427-words-nothe-sortw-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data cloud"), "aadt", "حالة 2")
تأكد_يساوي(ف("tent rocket tree star silver"), "entt", "حالة 3")
تأكد_يساوي(ف("level tree winter garden over quick brown"), "eellv", "حالة 4")
تأكد_يساوي(ف("pencil brown cloud tree purple apple banana kayak river"), "ceilnp", "حالة 5")
