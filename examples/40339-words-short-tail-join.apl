# مثال 40339 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter short, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40339-words-short-tail-join.apl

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
    لو طول(w) < 5:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow"), "", "حالة 2")
تأكد_يساوي(ف("tree pencil rocket fox over noon"), "ree ox ver oon", "حالة 3")
تأكد_يساوي(ف("market summer level moon jumps fox item forest"), "oon ox tem", "حالة 4")
تأكد_يساوي(ف("silver item loop cloud pencil night"), "tem oop", "حالة 5")
