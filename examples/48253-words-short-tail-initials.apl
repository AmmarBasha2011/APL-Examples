# مثال 48253 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter short, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48253-words-short-tail-initials.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon tent"), "oe", "حالة 2")
تأكد_يساوي(ف("planet cloud over noon quick"), "lvou", "حالة 3")
تأكد_يساوي(ف("over pencil lazy rocket brown list item data"), "varita", "حالة 4")
تأكد_يساوي(ف("winter item brown bridge code lazy data apple jumps"), "troaapu", "حالة 5")
