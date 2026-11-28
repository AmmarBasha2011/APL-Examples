# مثال 48043 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع مجموع الأطوال
# words filter nothe, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48043-words-nothe-first-chars.apl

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
    لو w != "the":
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick"), 1, "حالة 2")
تأكد_يساوي(ف("ocean eye river dog data"), 5, "حالة 3")
تأكد_يساوي(ف("item code garden quick quick fox fox loop"), 8, "حالة 4")
تأكد_يساوي(ف("stone forest yellow planet noon river dog radar"), 8, "حالة 5")
