# مثال 6923 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع أول عنصر
# words filter nothe, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6923-words-nothe-tag-first.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown"), "b5", "حالة 2")
تأكد_يساوي(ف("purple moon level bridge"), "p6", "حالة 3")
تأكد_يساوي(ف("fox forest yellow item list loop kayak"), "f3", "حالة 4")
تأكد_يساوي(ف("summer eye loop loop loop pencil item market tree"), "s6", "حالة 5")
