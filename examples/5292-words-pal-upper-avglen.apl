# مثال 5292 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع متوسط الطول (قسمة صحيحة)
# words filter pal, map upper, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5292-words-pal-upper-avglen.apl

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
    لو w == w[::-1]:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple quick"), 0, "حالة 2")
تأكد_يساوي(ف("star radar river jumps lazy"), 5, "حالة 3")
تأكد_يساوي(ف("loop dog yellow orange summer ocean river"), 0, "حالة 4")
تأكد_يساوي(ف("noon brown pencil brown brown winter bridge data list"), 4, "حالة 5")
