# مثال 12502 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع متوسط الطول (قسمة صحيحة)
# words filter early, map tail, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12502-words-early-tail-avglen.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow summer purple"), 0, "حالة 2")
تأكد_يساوي(ف("stone pencil summer summer cloud"), 4, "حالة 3")
تأكد_يساوي(ف("banana stone summer kayak ocean kayak brown fox"), 3, "حالة 4")
تأكد_يساوي(ف("star item forest tent purple planet list apple summer"), 3, "حالة 5")
