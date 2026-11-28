# مثال 6099 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter short, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6099-words-short-twice-avglen.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item banana eye"), 7, "حالة 2")
تأكد_يساوي(ف("code fox night brown over radar"), 8, "حالة 3")
تأكد_يساوي(ف("window over planet kayak window night forest"), 9, "حالة 4")
تأكد_يساوي(ف("cloud winter planet moon jumps noon data level"), 9, "حالة 5")
