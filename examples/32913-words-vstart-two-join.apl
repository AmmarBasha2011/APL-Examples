# مثال 32913 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter vstart, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32913-words-vstart-two-join.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light night"), "", "حالة 2")
تأكد_يساوي(ف("forest noon forest noon stone"), "", "حالة 3")
تأكد_يساوي(ف("pencil winter item winter market radar tree silver"), "it", "حالة 4")
تأكد_يساوي(ف("ocean purple yellow purple fox rocket tree tent"), "oc", "حالة 5")
