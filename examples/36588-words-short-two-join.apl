# مثال 36588 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter short, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36588-words-short-two-join.apl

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
    لو طول(w) < 6:
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the"), "th", "حالة 2")
تأكد_يساوي(ف("pencil river purple silver yellow banana"), "ri", "حالة 3")
تأكد_يساوي(ف("radar forest dog cloud level summer orange"), "ra do cl le", "حالة 4")
تأكد_يساوي(ف("loop cloud jumps market winter brown purple cloud"), "lo cl ju br cl", "حالة 5")
