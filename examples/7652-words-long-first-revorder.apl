# مثال 7652 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter long, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7652-words-long-first-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree cloud"), ["c"], "حالة 2")
تأكد_يساوي(ف("winter silver tree brown the"), ["b", "s", "w"], "حالة 3")
تأكد_يساوي(ف("banana planet star eye purple stone the apple"), ["a", "s", "p", "p", "b"], "حالة 4")
تأكد_يساوي(ف("moon loop brown rocket forest brown night"), ["n", "b", "f", "r", "b"], "حالة 5")
