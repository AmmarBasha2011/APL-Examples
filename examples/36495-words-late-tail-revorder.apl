# مثال 36495 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter late, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36495-words-late-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), ["ummer"], "حالة 2")
تأكد_يساوي(ف("the star radar silver market forest"), ["arket", "ilver", "adar", "tar", "he"], "حالة 3")
تأكد_يساوي(ف("kayak tree rocket moon silver level"), ["ilver", "oon", "ocket", "ree"], "حالة 4")
تأكد_يساوي(ف("banana planet light planet level loop apple rocket the"), ["he", "ocket", "lanet", "lanet"], "حالة 5")
