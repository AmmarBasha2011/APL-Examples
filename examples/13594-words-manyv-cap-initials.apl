# مثال 13594 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة
# words filter manyv, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13594-words-manyv-cap-initials.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest level orange"), "FLO", "حالة 2")
تأكد_يساوي(ف("banana tent summer quick rocket the"), "BSQR", "حالة 3")
تأكد_يساوي(ف("yellow winter over moon apple dog winter over"), "YWOMAWO", "حالة 4")
تأكد_يساوي(ف("yellow loop noon stone tree bridge light"), "YLNSTB", "حالة 5")
