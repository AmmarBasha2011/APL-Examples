# مثال 30059 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30059-words-hasoo-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent yellow planet"), ["ellowy"], "حالة 2")
تأكد_يساوي(ف("data ocean the ocean stone tent"), [], "حالة 3")
تأكد_يساوي(ف("apple ocean noon orange bridge rocket"), ["nnoo", "aelpp"], "حالة 4")
تأكد_يساوي(ف("bridge stone dog eye kayak list light pencil market"), [], "حالة 5")
