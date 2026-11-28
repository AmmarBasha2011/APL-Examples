# مثال 13900 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter manyv, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13900-words-manyv-tag-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden code market"), "g6 c4 m6", "حالة 2")
تأكد_يساوي(ف("item light apple kayak"), "i4 a5 k5", "حالة 3")
تأكد_يساوي(ف("eye purple market orange moon moon cloud kayak"), "e3 p6 m6 o6 m4 m4 c5 k5", "حالة 4")
تأكد_يساوي(ف("tent summer fox night planet pencil river lazy tree"), "s6 p6 p6 r5 t4", "حالة 5")
