# مثال 39676 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter hasoo, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39676-words-hasoo-last-join.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level loop purple"), "p", "حالة 2")
تأكد_يساوي(ف("moon brown data light code data"), "n", "حالة 3")
تأكد_يساوي(ف("orange ocean yellow cloud moon"), "w n", "حالة 4")
تأكد_يساوي(ف("night yellow eye eye level the tent light lazy"), "w", "حالة 5")
