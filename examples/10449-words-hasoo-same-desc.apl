# مثال 10449 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10449-words-hasoo-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest stone tree"), ["tree"], "حالة 2")
تأكد_يساوي(ف("purple ocean kayak jumps tree river"), ["tree"], "حالة 3")
تأكد_يساوي(ف("summer orange purple data level fox"), ["summer"], "حالة 4")
تأكد_يساوي(ف("over radar winter night tent over silver radar"), [], "حالة 5")
