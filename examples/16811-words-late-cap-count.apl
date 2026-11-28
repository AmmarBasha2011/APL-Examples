# مثال 16811 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع العدد
# words filter late, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16811-words-late-cap-count.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge moon"), 1, "حالة 2")
تأكد_يساوي(ف("banana banana the winter"), 2, "حالة 3")
تأكد_يساوي(ف("quick garden rocket yellow ocean light loop over"), 5, "حالة 4")
تأكد_يساوي(ف("bridge purple forest window light orange data apple data"), 3, "حالة 5")
