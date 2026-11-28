# مثال 9313 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر
# words filter early, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9313-words-early-tail-longest.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon lazy fox"), "azy", "حالة 2")
تأكد_يساوي(ف("radar eye brown fox ocean banana"), "anana", "حالة 3")
تأكد_يساوي(ف("pencil data loop cloud summer bridge moon yellow"), "ridge", "حالة 4")
تأكد_يساوي(ف("noon fox radar kayak data purple silver"), "ayak", "حالة 5")
