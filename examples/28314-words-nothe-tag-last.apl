# مثال 28314 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع آخر عنصر
# words filter nothe, map tag, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28314-words-nothe-tag-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer list"), "l4", "حالة 2")
تأكد_يساوي(ف("eye tent bridge forest"), "f6", "حالة 3")
تأكد_يساوي(ف("brown orange quick purple river bridge market jumps"), "j5", "حالة 4")
تأكد_يساوي(ف("garden eye kayak star planet winter fox yellow"), "y6", "حالة 5")
