# مثال 42119 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter long, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42119-words-long-tail-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "", "حالة 2")
تأكد_يساوي(ف("loop quick item moon banana"), "uick anana", "حالة 3")
تأكد_يساوي(ف("river noon kayak radar pencil loop"), "iver ayak adar encil", "حالة 4")
تأكد_يساوي(ف("jumps ocean lazy code winter eye list"), "umps cean inter", "حالة 5")
