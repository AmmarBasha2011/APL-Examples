# مثال 30385 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter manyv, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30385-words-manyv-tag-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop river"), ["r5", "l4"], "حالة 2")
تأكد_يساوي(ف("item moon light brown the code"), ["c4", "m4", "i4"], "حالة 3")
تأكد_يساوي(ف("noon brown tree bridge silver silver lazy"), ["s6", "s6", "b6", "t4", "n4"], "حالة 4")
تأكد_يساوي(ف("rocket lazy night summer quick code purple level dog"), ["l5", "p6", "c4", "q5", "s6", "r6"], "حالة 5")
