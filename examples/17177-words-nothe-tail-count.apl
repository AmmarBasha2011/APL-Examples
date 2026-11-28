# مثال 17177 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع العدد
# words filter nothe, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17177-words-nothe-tail-count.apl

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
      r.أضف(w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown lazy"), 2, "حالة 2")
تأكد_يساوي(ف("level purple garden yellow level summer"), 6, "حالة 3")
تأكد_يساوي(ف("yellow silver river radar light"), 5, "حالة 4")
تأكد_يساوي(ف("planet summer purple radar apple ocean noon the noon"), 8, "حالة 5")
