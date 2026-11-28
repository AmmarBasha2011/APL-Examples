# مثال 41486 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع متوسط الطول (قسمة صحيحة)
# words filter nothe, map stars, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41486-words-nothe-stars-avglen.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 6, "حالة 2")
تأكد_يساوي(ف("brown light data the item ocean"), 6, "حالة 3")
تأكد_يساوي(ف("window river quick silver jumps planet lazy"), 7, "حالة 4")
تأكد_يساوي(ف("window over rocket dog fox winter loop data dog"), 6, "حالة 5")
