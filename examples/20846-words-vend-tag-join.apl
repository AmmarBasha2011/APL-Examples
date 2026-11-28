# مثال 20846 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter vend, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20846-words-vend-tag-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent dog"), "", "حالة 2")
تأكد_يساوي(ف("planet tent tent window bridge"), "b6", "حالة 3")
تأكد_يساوي(ف("level quick jumps planet pencil garden ocean garden"), "", "حالة 4")
تأكد_يساوي(ف("tree kayak yellow kayak star moon the"), "t4 t3", "حالة 5")
