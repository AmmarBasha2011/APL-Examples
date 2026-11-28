# مثال 40909 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع العدد
# words filter manyv, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40909-words-manyv-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the brown"), 0, "حالة 2")
تأكد_يساوي(ف("forest rocket brown brown apple"), 3, "حالة 3")
تأكد_يساوي(ف("pencil winter loop river apple planet lazy rocket"), 7, "حالة 4")
تأكد_يساوي(ف("ocean item code summer loop garden data rocket silver"), 9, "حالة 5")
