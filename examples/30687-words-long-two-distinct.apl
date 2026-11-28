# مثال 30687 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع عدد المختلف
# words filter long, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30687-words-long-two-distinct.apl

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
    لو طول(w) > 4:
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple"), 1, "حالة 2")
تأكد_يساوي(ف("star pencil bridge quick item radar"), 4, "حالة 3")
تأكد_يساوي(ف("garden orange market garden level winter level radar"), 6, "حالة 4")
تأكد_يساوي(ف("winter quick code winter silver light code forest"), 5, "حالة 5")
