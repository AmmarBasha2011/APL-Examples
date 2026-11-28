# مثال 38848 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter nothe, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38848-words-nothe-upper-chars.apl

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
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow kayak"), 11, "حالة 2")
تأكد_يساوي(ف("data window brown over ocean"), 24, "حالة 3")
تأكد_يساوي(ف("window light loop garden jumps kayak kayak"), 36, "حالة 4")
تأكد_يساوي(ف("list summer jumps orange level item over"), 34, "حالة 5")
