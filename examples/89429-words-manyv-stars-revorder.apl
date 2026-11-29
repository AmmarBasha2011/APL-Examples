# مثال 89429 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter manyv, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/89429-words-manyv-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud brown"), ["*cloud*"], "حالة 2")
تأكد_يساوي(ف("cloud planet list light loop the"), ["*loop*", "*planet*", "*cloud*"], "حالة 3")
تأكد_يساوي(ف("yellow moon river garden silver item"), ["*item*", "*silver*", "*garden*", "*river*", "*moon*", "*yellow*"], "حالة 4")
تأكد_يساوي(ف("yellow tent purple pencil light forest apple light market"), ["*market*", "*apple*", "*forest*", "*pencil*", "*purple*", "*yellow*"], "حالة 5")
