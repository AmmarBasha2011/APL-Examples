# مثال 13963 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter long, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13963-words-long-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over night"), "Night", "حالة 2")
تأكد_يساوي(ف("data silver eye pencil tent"), "Silver Pencil", "حالة 3")
تأكد_يساوي(ف("bridge ocean eye cloud quick"), "Bridge Ocean Cloud Quick", "حالة 4")
تأكد_يساوي(ف("planet over tent fox list the rocket silver winter"), "Planet Rocket Silver Winter", "حالة 5")
