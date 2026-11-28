# مثال 9799 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter evlen, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9799-words-evlen-sortw-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog noon"), "nnoo", "حالة 2")
تأكد_يساوي(ف("yellow tent planet the noon summer"), "ellowy entt aelnpt nnoo emmrsu", "حالة 3")
تأكد_يساوي(ف("river winter planet the window level apple"), "einrtw aelnpt dinoww", "حالة 4")
تأكد_يساوي(ف("tree noon over loop noon level tree"), "eert nnoo eorv loop nnoo eert", "حالة 5")
