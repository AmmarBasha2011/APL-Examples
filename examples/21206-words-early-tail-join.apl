# مثال 21206 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter early, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21206-words-early-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox eye"), "ox ye", "حالة 2")
تأكد_يساوي(ف("item star market list"), "tem ist", "حالة 3")
تأكد_يساوي(ف("data orange the winter code window"), "ata ode", "حالة 4")
تأكد_يساوي(ف("stone summer noon kayak over summer lazy banana"), "ayak azy anana", "حالة 5")
