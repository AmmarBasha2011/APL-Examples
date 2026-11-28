# مثال 18926 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter manyv, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18926-words-manyv-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level lazy brown"), "le", "حالة 2")
تأكد_يساوي(ف("rocket noon eye fox"), "ro no ey", "حالة 3")
تأكد_يساوي(ف("brown summer planet star dog radar"), "su pl ra", "حالة 4")
تأكد_يساوي(ف("list winter item the summer radar jumps"), "wi it su ra", "حالة 5")
