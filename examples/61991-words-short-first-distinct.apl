# مثال 61991 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع عدد المختلف
# words filter short, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/61991-words-short-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange window"), 0, "حالة 2")
تأكد_يساوي(ف("noon list noon purple light fox"), 3, "حالة 3")
تأكد_يساوي(ف("code dog winter dog rocket"), 2, "حالة 4")
تأكد_يساوي(ف("tree list silver apple window noon quick"), 5, "حالة 5")
