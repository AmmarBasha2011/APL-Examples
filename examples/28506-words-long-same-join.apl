# مثال 28506 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter long, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28506-words-long-same-join.apl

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
    لو طول(w) > 3:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over winter"), "over winter", "حالة 2")
تأكد_يساوي(ف("cloud data jumps banana summer"), "cloud data jumps banana summer", "حالة 3")
تأكد_يساوي(ف("winter code winter radar tent star"), "winter code winter radar tent star", "حالة 4")
تأكد_يساوي(ف("planet moon eye yellow item moon dog list"), "planet moon yellow item moon list", "حالة 5")
