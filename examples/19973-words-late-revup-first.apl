# مثال 19973 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر
# words filter late, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19973-words-late-revup-first.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy item garden"), "", "حالة 2")
تأكد_يساوي(ف("market garden purple planet fox"), "TEKRAM", "حالة 3")
تأكد_يساوي(ف("jumps rocket light eye yellow dog"), "TEKCOR", "حالة 4")
تأكد_يساوي(ف("tent yellow noon bridge eye yellow"), "TNET", "حالة 5")
