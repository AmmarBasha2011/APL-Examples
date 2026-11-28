# مثال 41777 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter early, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41777-words-early-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "", "حالة 2")
تأكد_يساوي(ف("market cloud rocket light noon"), "Cloud Light", "حالة 3")
تأكد_يساوي(ف("dog orange market code banana level code data"), "Dog Code Banana Level Code Data", "حالة 4")
تأكد_يساوي(ف("cloud garden fox forest cloud the eye eye"), "Cloud Garden Fox Forest Cloud Eye Eye", "حالة 5")
