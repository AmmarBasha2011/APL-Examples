# مثال 30565 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter long, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30565-words-long-revup-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), [], "حالة 2")
تأكد_يساوي(ف("star bridge noon cloud cloud"), ["DUOLC", "DUOLC", "EGDIRB", "NOON", "RATS"], "حالة 3")
تأكد_يساوي(ف("bridge summer cloud tent the"), ["DUOLC", "EGDIRB", "REMMUS", "TNET"], "حالة 4")
تأكد_يساوي(ف("tent purple cloud data garden pencil cloud"), ["ATAD", "DUOLC", "DUOLC", "ELPRUP", "LICNEP", "NEDRAG", "TNET"], "حالة 5")
