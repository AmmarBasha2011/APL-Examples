# مثال 22245 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22245-words-hasoo-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest pencil pencil"), [], "حالة 2")
تأكد_يساوي(ف("orange item night river summer lazy"), ["su"], "حالة 3")
تأكد_يساوي(ف("silver bridge noon data cloud brown fox summer"), ["su", "no"], "حالة 4")
تأكد_يساوي(ف("the eye silver tree over moon tent tent"), ["tr", "mo"], "حالة 5")
