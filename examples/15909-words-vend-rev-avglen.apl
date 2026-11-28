# مثال 15909 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter vend, map rev, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15909-words-vend-rev-avglen.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the jumps summer"), 3, "حالة 2")
تأكد_يساوي(ف("eye brown yellow pencil data"), 3, "حالة 3")
تأكد_يساوي(ف("moon over orange cloud quick planet light"), 6, "حالة 4")
تأكد_يساوي(ف("lazy tent tree orange market brown pencil light"), 5, "حالة 5")
