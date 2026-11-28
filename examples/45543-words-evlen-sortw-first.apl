# مثال 45543 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر
# words filter evlen, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45543-words-evlen-sortw-first.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop level eye"), "loop", "حالة 2")
تأكد_يساوي(ف("level silver cloud banana moon"), "eilrsv", "حالة 3")
تأكد_يساوي(ف("radar jumps tent night kayak brown cloud"), "entt", "حالة 4")
تأكد_يساوي(ف("loop jumps apple ocean noon planet eye rocket"), "loop", "حالة 5")
