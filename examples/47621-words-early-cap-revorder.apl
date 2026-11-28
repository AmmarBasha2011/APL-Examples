# مثال 47621 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter early, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47621-words-early-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean fox"), ["Fox"], "حالة 2")
تأكد_يساوي(ف("level stone cloud night eye"), ["Eye", "Cloud", "Level"], "حالة 3")
تأكد_يساوي(ف("pencil eye window banana brown orange"), ["Brown", "Banana", "Eye"], "حالة 4")
تأكد_يساوي(ف("yellow pencil forest list window apple star quick planet"), ["Apple", "List", "Forest"], "حالة 5")
