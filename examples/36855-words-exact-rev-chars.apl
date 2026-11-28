# مثال 36855 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع مجموع الأطوال
# words filter exact, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36855-words-exact-rev-chars.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over list ocean"), 0, "حالة 2")
تأكد_يساوي(ف("brown the tree item quick"), 0, "حالة 3")
تأكد_يساوي(ف("bridge forest garden light stone brown silver data"), 24, "حالة 4")
تأكد_يساوي(ف("kayak brown code window night tent moon cloud"), 6, "حالة 5")
