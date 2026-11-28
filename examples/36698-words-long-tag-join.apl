# مثال 36698 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter long, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36698-words-long-tag-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye banana"), "b6", "حالة 2")
تأكد_يساوي(ف("ocean cloud eye list"), "o5 c5 l4", "حالة 3")
تأكد_يساوي(ف("winter rocket purple star quick purple tent list"), "w6 r6 p6 s4 q5 p6 t4 l4", "حالة 4")
تأكد_يساوي(ف("radar tent code pencil garden planet pencil"), "r5 t4 c4 p6 g6 p6 p6", "حالة 5")
