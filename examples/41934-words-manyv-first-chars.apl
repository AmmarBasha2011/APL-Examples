# مثال 41934 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع مجموع الأطوال
# words filter manyv, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41934-words-manyv-first-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak over"), 2, "حالة 2")
تأكد_يساوي(ف("tree level noon winter the"), 4, "حالة 3")
تأكد_يساوي(ف("rocket stone market winter forest tent"), 5, "حالة 4")
تأكد_يساوي(ف("fox garden item brown loop quick level dog"), 5, "حالة 5")
