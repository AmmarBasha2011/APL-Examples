# مثال 46822 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter short, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46822-words-short-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet code yellow"), "CODE", "حالة 2")
تأكد_يساوي(ف("planet winter silver yellow"), "", "حالة 3")
تأكد_يساوي(ف("over dog eye over purple ocean banana"), "OVER", "حالة 4")
تأكد_يساوي(ف("level over loop night noon forest river river fox"), "LEVEL", "حالة 5")
