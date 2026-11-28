# مثال 19927 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter early, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19927-words-early-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple dog"), "aelpp dgo", "حالة 2")
تأكد_يساوي(ف("market banana list silver"), "aaabnn ilst", "حالة 3")
تأكد_يساوي(ف("apple brown data kayak code"), "aelpp bnorw aadt aakky cdeo", "حالة 4")
تأكد_يساوي(ف("quick fox lazy winter lazy fox night dog"), "fox alyz alyz fox dgo", "حالة 5")
