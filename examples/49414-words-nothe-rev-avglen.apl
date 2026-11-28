# مثال 49414 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter nothe, map rev, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49414-words-nothe-rev-avglen.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye"), 3, "حالة 2")
تأكد_يساوي(ف("level purple summer dog star light"), 4, "حالة 3")
تأكد_يساوي(ف("tree yellow market silver planet river loop"), 5, "حالة 4")
تأكد_يساوي(ف("river rocket silver banana purple river jumps the"), 5, "حالة 5")
