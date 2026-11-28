# مثال 10170 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف
# words filter evlen, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10170-words-evlen-sortw-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over river summer"), 2, "حالة 2")
تأكد_يساوي(ف("lazy code code rocket lazy planet"), 4, "حالة 3")
تأكد_يساوي(ف("ocean the orange river garden code tent"), 4, "حالة 4")
تأكد_يساوي(ف("data night star over winter code fox night cloud"), 5, "حالة 5")
