# مثال 33934 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33934-words-hasoo-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye list window"), [], "حالة 2")
تأكد_يساوي(ف("rocket the eye window"), [], "حالة 3")
تأكد_يساوي(ف("light the summer night moon kayak"), ["remmus", "noom"], "حالة 4")
تأكد_يساوي(ف("bridge ocean summer night dog loop planet list level"), ["remmus", "pool"], "حالة 5")
