# مثال 33266 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter manyv, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33266-words-manyv-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "", "حالة 2")
تأكد_يساوي(ف("night garden data code"), "n a e", "حالة 3")
تأكد_يساوي(ف("over cloud tree noon radar noon list night"), "r d e n r n", "حالة 4")
تأكد_يساوي(ف("yellow list quick planet jumps silver jumps"), "w k t r", "حالة 5")
