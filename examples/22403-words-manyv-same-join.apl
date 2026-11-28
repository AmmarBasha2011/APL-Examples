# مثال 22403 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter manyv, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22403-words-manyv-same-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "level", "حالة 2")
تأكد_يساوي(ف("code window lazy data"), "code window data", "حالة 3")
تأكد_يساوي(ف("tree bridge orange rocket loop"), "tree bridge orange rocket loop", "حالة 4")
تأكد_يساوي(ف("tree the planet winter window cloud"), "tree planet winter window cloud", "حالة 5")
