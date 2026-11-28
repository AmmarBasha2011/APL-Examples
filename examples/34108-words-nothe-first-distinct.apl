# مثال 34108 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عدد المختلف
# words filter nothe, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34108-words-nothe-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog fox kayak"), 3, "حالة 2")
تأكد_يساوي(ف("garden loop the pencil"), 3, "حالة 3")
تأكد_يساوي(ف("planet loop stone ocean pencil"), 4, "حالة 4")
تأكد_يساوي(ف("planet moon bridge stone river noon"), 6, "حالة 5")
