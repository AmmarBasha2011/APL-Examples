# مثال 22969 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter pal, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22969-words-pal-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy kayak"), ["k"], "حالة 2")
تأكد_يساوي(ف("cloud rocket item tree yellow"), [], "حالة 3")
تأكد_يساوي(ف("tent star bridge rocket eye dog"), ["e"], "حالة 4")
تأكد_يساوي(ف("cloud list ocean river data silver tent tree cloud"), [], "حالة 5")
