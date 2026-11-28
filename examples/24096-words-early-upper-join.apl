# مثال 24096 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter early, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24096-words-early-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "LEVEL", "حالة 2")
تأكد_يساوي(ف("level star level river tree dog"), "LEVEL LEVEL DOG", "حالة 3")
تأكد_يساوي(ف("brown yellow kayak stone data window noon forest"), "BROWN KAYAK DATA FOREST", "حالة 4")
تأكد_يساوي(ف("noon winter summer forest lazy light over tent"), "FOREST LAZY LIGHT", "حالة 5")
