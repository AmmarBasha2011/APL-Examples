# مثال 6558 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أول عنصر
# words filter nothe, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6558-words-nothe-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge loop moon"), "e", "حالة 2")
تأكد_يساوي(ف("purple summer stone jumps ocean"), "e", "حالة 3")
تأكد_يساوي(ف("loop dog forest quick noon river"), "p", "حالة 4")
تأكد_يساوي(ف("apple quick banana garden code kayak"), "e", "حالة 5")
