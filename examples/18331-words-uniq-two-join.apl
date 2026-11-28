# مثال 18331 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter uniq, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18331-words-uniq-two-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon fox pencil"), "fo pe", "حالة 2")
تأكد_يساوي(ف("loop night garden light"), "ni ga li", "حالة 3")
تأكد_يساوي(ف("yellow market radar winter market market rocket cloud"), "ma wi ma ma ro cl", "حالة 4")
تأكد_يساوي(ف("level level forest item banana planet market tree"), "fo it pl ma", "حالة 5")
