# مثال 18724 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter early, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18724-words-early-upper-chars.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean"), 0, "حالة 2")
تأكد_يساوي(ف("winter yellow moon night garden yellow"), 6, "حالة 3")
تأكد_يساوي(ف("pencil noon tent level winter summer forest market"), 11, "حالة 4")
تأكد_يساوي(ف("pencil noon orange tent stone dog bridge dog"), 12, "حالة 5")
