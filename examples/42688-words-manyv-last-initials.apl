# مثال 42688 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter manyv, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42688-words-manyv-last-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light window"), "w", "حالة 2")
تأكد_يساوي(ف("orange kayak stone brown tree"), "ekee", "حالة 3")
تأكد_يساوي(ف("silver brown market fox window orange night"), "rtwe", "حالة 4")
تأكد_يساوي(ف("loop loop light tree list yellow market kayak noon"), "ppewtkn", "حالة 5")
