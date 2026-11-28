# مثال 24833 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق أول حرفين، ونطلع أول عنصر
# words filter short, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24833-words-short-two-first.apl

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
    لو طول(w) < 4:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean apple bridge"), "", "حالة 2")
تأكد_يساوي(ف("tree eye code window banana"), "ey", "حالة 3")
تأكد_يساوي(ف("list tent fox garden light orange ocean orange"), "fo", "حالة 4")
تأكد_يساوي(ف("the over market apple tree pencil kayak apple bridge"), "th", "حالة 5")
