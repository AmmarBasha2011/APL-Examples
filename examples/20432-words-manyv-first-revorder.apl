# مثال 20432 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter manyv, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20432-words-manyv-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), ["p"], "حالة 2")
تأكد_يساوي(ف("ocean level fox light tree yellow"), ["y", "t", "l", "o"], "حالة 3")
تأكد_يساوي(ف("banana stone dog lazy kayak moon market quick"), ["q", "m", "m", "k", "s", "b"], "حالة 4")
تأكد_يساوي(ف("jumps moon pencil moon silver tree quick dog"), ["q", "t", "s", "m", "p", "m"], "حالة 5")
