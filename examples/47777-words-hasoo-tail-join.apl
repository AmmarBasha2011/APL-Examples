# مثال 47777 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter hasoo, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47777-words-hasoo-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden kayak"), "", "حالة 2")
تأكد_يساوي(ف("cloud star banana orange lazy river"), "", "حالة 3")
تأكد_يساوي(ف("garden level moon list tree tent yellow ocean"), "oon ree ellow", "حالة 4")
تأكد_يساوي(ف("brown apple silver tree garden tree"), "pple ree ree", "حالة 5")
