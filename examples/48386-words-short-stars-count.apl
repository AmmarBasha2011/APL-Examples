# مثال 48386 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع العدد
# words filter short, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48386-words-short-stars-count.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog yellow winter"), 1, "حالة 2")
تأكد_يساوي(ف("over summer list window level stone"), 2, "حالة 3")
تأكد_يساوي(ف("winter cloud quick summer kayak"), 0, "حالة 4")
تأكد_يساوي(ف("winter winter level cloud bridge summer"), 0, "حالة 5")
