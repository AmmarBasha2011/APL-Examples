# مثال 29567 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter nothe, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29567-words-nothe-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star star apple"), "s s a", "حالة 2")
تأكد_يساوي(ف("the river planet market"), "r p m", "حالة 3")
تأكد_يساوي(ف("level radar level purple yellow silver over planet"), "l r l p y s o p", "حالة 4")
تأكد_يساوي(ف("radar level apple night window level code"), "r l a n w l c", "حالة 5")
