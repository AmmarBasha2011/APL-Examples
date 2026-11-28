# مثال 28773 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter nothe, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28773-words-nothe-tag-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet bridge"), ["b6", "p6"], "حالة 2")
تأكد_يساوي(ف("eye tent brown code orange radar"), ["r5", "o6", "c4", "b5", "t4", "e3"], "حالة 3")
تأكد_يساوي(ف("purple light tree banana tree fox quick winter"), ["w6", "q5", "f3", "t4", "b6", "t4", "l5", "p6"], "حالة 4")
تأكد_يساوي(ف("orange garden item forest moon code"), ["c4", "m4", "f6", "i4", "g6", "o6"], "حالة 5")
