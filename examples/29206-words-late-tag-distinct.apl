# مثال 29206 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter late, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29206-words-late-tag-distinct.apl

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
    لو w[0] >= "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star window yellow"), 3, "حالة 2")
تأكد_يساوي(ف("rocket silver forest moon night code"), 4, "حالة 3")
تأكد_يساوي(ف("moon light level loop planet code forest light"), 2, "حالة 4")
تأكد_يساوي(ف("kayak cloud item silver fox quick purple winter"), 4, "حالة 5")
