# مثال 25532 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter hasa, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25532-words-hasa-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple eye"), "", "حالة 2")
تأكد_يساوي(ف("fox fox yellow yellow noon"), "", "حالة 3")
تأكد_يساوي(ف("tent garden forest jumps data"), "gd", "حالة 4")
تأكد_يساوي(ف("data data noon banana jumps winter tent stone item"), "ddb", "حالة 5")
