# مثال 10824 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter hasoo, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10824-words-hasoo-twice-avglen.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list window night"), 0, "حالة 2")
تأكد_يساوي(ف("yellow jumps code star lazy"), 12, "حالة 3")
تأكد_يساوي(ف("banana river yellow cloud river winter loop silver"), 10, "حالة 4")
تأكد_يساوي(ف("banana star cloud loop noon forest moon pencil"), 8, "حالة 5")
