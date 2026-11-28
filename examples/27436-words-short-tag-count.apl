# مثال 27436 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف مع الطول، ونطلع العدد
# words filter short, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27436-words-short-tag-count.apl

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
    لو طول(w) < 5:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge yellow"), 0, "حالة 2")
تأكد_يساوي(ف("item tree garden summer radar yellow"), 2, "حالة 3")
تأكد_يساوي(ف("tree orange dog garden garden"), 2, "حالة 4")
تأكد_يساوي(ف("the cloud tree kayak list forest eye orange market"), 4, "حالة 5")
