# مثال 40855 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف مع الطول، ونطلع العدد
# words filter long, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40855-words-long-tag-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye tent radar"), 2, "حالة 2")
تأكد_يساوي(ف("apple window banana data market radar"), 6, "حالة 3")
تأكد_يساوي(ف("night item tree level brown"), 5, "حالة 4")
تأكد_يساوي(ف("banana banana winter the rocket bridge stone"), 6, "حالة 5")
