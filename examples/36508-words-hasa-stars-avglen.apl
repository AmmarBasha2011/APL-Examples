# مثال 36508 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع متوسط الطول (قسمة صحيحة)
# words filter hasa, map stars, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36508-words-hasa-stars-avglen.apl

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
    لو "a" في w:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps eye yellow"), 0, "حالة 2")
تأكد_يساوي(ف("stone eye fox lazy apple"), 6, "حالة 3")
تأكد_يساوي(ف("fox market moon loop river data fox the"), 7, "حالة 4")
تأكد_يساوي(ف("brown item rocket banana window kayak banana summer purple"), 7, "حالة 5")
