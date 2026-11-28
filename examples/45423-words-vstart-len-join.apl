# مثال 45423 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الدمج بمسافة
# words filter vstart, map len, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45423-words-vstart-len-join.apl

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
      r.أضف(str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code light loop"), "", "حالة 2")
تأكد_يساوي(ف("stone over quick brown lazy cloud"), "4", "حالة 3")
تأكد_يساوي(ف("rocket night ocean market brown item planet stone"), "5 4", "حالة 4")
تأكد_يساوي(ف("market market rocket data night code data cloud"), "", "حالة 5")
