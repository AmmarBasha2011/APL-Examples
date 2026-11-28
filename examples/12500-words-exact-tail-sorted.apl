# مثال 12500 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter exact, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12500-words-exact-tail-sorted.apl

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
    لو طول(w) == 3:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange tree"), [], "حالة 2")
تأكد_يساوي(ف("the window radar list planet cloud"), ["he"], "حالة 3")
تأكد_يساوي(ف("tree code purple eye list"), ["ye"], "حالة 4")
تأكد_يساوي(ف("apple forest silver silver fox star summer"), ["ox"], "حالة 5")
