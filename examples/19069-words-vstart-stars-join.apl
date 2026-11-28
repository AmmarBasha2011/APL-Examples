# مثال 19069 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter vstart, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19069-words-vstart-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data cloud"), "", "حالة 2")
تأكد_يساوي(ف("apple over purple orange rocket bridge"), "*apple* *over* *orange*", "حالة 3")
تأكد_يساوي(ف("night night winter tent quick ocean"), "*ocean*", "حالة 4")
تأكد_يساوي(ف("pencil list garden level planet tent summer purple"), "", "حالة 5")
