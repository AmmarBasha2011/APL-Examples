# مثال 23620 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع الدمج من غير مسافة
# words filter hasoo, map len, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23620-words-hasoo-len-cat.apl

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
      r.أضف(str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps light"), "", "حالة 2")
تأكد_يساوي(ف("code banana brown the"), "", "حالة 3")
تأكد_يساوي(ف("kayak data data moon forest planet pencil rocket"), "4", "حالة 4")
تأكد_يساوي(ف("summer garden winter cloud planet purple tent noon item"), "64", "حالة 5")
