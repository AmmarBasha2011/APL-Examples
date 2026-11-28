# مثال 40831 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع أطول عنصر
# words filter manyv, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40831-words-manyv-first-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "q", "حالة 2")
تأكد_يساوي(ف("ocean eye planet summer"), "o", "حالة 3")
تأكد_يساوي(ف("kayak radar radar loop lazy window pencil"), "k", "حالة 4")
تأكد_يساوي(ف("noon silver purple lazy level river night summer"), "n", "حالة 5")
