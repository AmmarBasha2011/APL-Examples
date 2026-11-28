# مثال 38691 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter manyv, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38691-words-manyv-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market the kayak"), "mk", "حالة 2")
تأكد_يساوي(ف("pencil banana lazy river fox"), "pbr", "حالة 3")
تأكد_يساوي(ف("tree yellow tent code ocean"), "tyco", "حالة 4")
تأكد_يساوي(ف("bridge yellow tent cloud cloud light stone light"), "byccs", "حالة 5")
