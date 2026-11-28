# مثال 35640 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق آخر حرف، ونطلع العدد
# words filter exact, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35640-words-exact-last-count.apl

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
    لو طول(w) == 5:
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak"), 1, "حالة 2")
تأكد_يساوي(ف("apple orange silver tree"), 1, "حالة 3")
تأكد_يساوي(ف("lazy over river stone the window"), 2, "حالة 4")
تأكد_يساوي(ف("rocket over orange bridge kayak summer window pencil code"), 1, "حالة 5")
