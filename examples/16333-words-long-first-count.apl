# مثال 16333 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف، ونطلع العدد
# words filter long, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16333-words-long-first-count.apl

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
    لو طول(w) > 5:
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop code quick"), 0, "حالة 2")
تأكد_يساوي(ف("quick bridge light ocean loop"), 1, "حالة 3")
تأكد_يساوي(ف("radar noon river bridge winter"), 2, "حالة 4")
تأكد_يساوي(ف("star ocean data loop light yellow stone kayak item"), 1, "حالة 5")
