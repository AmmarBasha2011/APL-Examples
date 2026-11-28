# مثال 12919 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12919-words-manyv-same-desc.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple planet"), ["purple", "planet"], "حالة 2")
تأكد_يساوي(ف("bridge stone tree bridge"), ["tree", "stone", "bridge", "bridge"], "حالة 3")
تأكد_يساوي(ف("stone cloud data purple list"), ["stone", "purple", "data", "cloud"], "حالة 4")
تأكد_يساوي(ف("night brown tree lazy stone cloud loop pencil"), ["tree", "stone", "pencil", "loop", "cloud"], "حالة 5")
