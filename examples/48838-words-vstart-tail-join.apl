# مثال 48838 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter vstart, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48838-words-vstart-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps item"), "tem", "حالة 2")
تأكد_يساوي(ف("light silver rocket planet bridge noon"), "", "حالة 3")
تأكد_يساوي(ف("pencil planet stone orange apple apple item"), "range pple pple tem", "حالة 4")
تأكد_يساوي(ف("fox radar jumps eye market yellow"), "ye", "حالة 5")
