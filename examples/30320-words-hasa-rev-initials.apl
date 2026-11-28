# مثال 30320 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter hasa, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30320-words-hasa-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak pencil rocket"), "k", "حالة 2")
تأكد_يساوي(ف("pencil noon loop bridge star market"), "rt", "حالة 3")
تأكد_يساوي(ف("data tree loop summer data jumps loop"), "aa", "حالة 4")
تأكد_يساوي(ف("tent over dog silver kayak ocean summer over dog"), "kn", "حالة 5")
