# مثال 9433 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الحروف الأولى مدموجة
# words filter manyv, map stars, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9433-words-manyv-stars-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code window"), "**", "حالة 2")
تأكد_يساوي(ف("tent list orange bridge the"), "**", "حالة 3")
تأكد_يساوي(ف("dog forest moon moon silver garden jumps"), "*****", "حالة 4")
تأكد_يساوي(ف("pencil planet quick cloud purple stone kayak brown dog"), "*******", "حالة 5")
