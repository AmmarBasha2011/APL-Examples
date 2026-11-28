# مثال 6821 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع آخر عنصر
# words filter uniq, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6821-words-uniq-last-last.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "t", "حالة 2")
تأكد_يساوي(ف("garden loop radar garden over light"), "t", "حالة 3")
تأكد_يساوي(ف("tent bridge winter pencil lazy silver the item"), "m", "حالة 4")
تأكد_يساوي(ف("lazy bridge level winter loop code apple over"), "r", "حالة 5")
