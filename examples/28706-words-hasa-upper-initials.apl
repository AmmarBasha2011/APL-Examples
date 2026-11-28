# مثال 28706 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter hasa, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28706-words-hasa-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the river"), "", "حالة 2")
تأكد_يساوي(ف("ocean market pencil garden forest rocket"), "OMG", "حالة 3")
تأكد_يساوي(ف("market loop silver pencil noon rocket kayak light"), "MK", "حالة 4")
تأكد_يساوي(ف("eye silver eye night light cloud planet radar"), "PR", "حالة 5")
