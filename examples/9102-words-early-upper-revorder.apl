# مثال 9102 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter early, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9102-words-early-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone tree"), [], "حالة 2")
تأكد_يساوي(ف("window forest star summer eye"), ["EYE", "FOREST"], "حالة 3")
تأكد_يساوي(ف("over stone summer over planet item noon stone"), ["ITEM"], "حالة 4")
تأكد_يساوي(ف("data window loop banana cloud ocean list"), ["LIST", "CLOUD", "BANANA", "LOOP", "DATA"], "حالة 5")
