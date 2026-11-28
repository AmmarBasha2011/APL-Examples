# مثال 45470 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف مع الطول، ونطلع العدد
# words filter hasoo, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45470-words-hasoo-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet cloud"), 0, "حالة 2")
تأكد_يساوي(ف("orange eye data stone quick"), 0, "حالة 3")
تأكد_يساوي(ف("tree banana tree dog market dog orange apple"), 3, "حالة 4")
تأكد_يساوي(ف("loop noon stone forest star planet tent purple banana"), 2, "حالة 5")
