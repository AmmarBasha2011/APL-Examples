# مثال 31633 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع آخر عنصر
# words filter manyv, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31633-words-manyv-same-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "tree", "حالة 2")
تأكد_يساوي(ف("loop river brown forest orange code"), "code", "حالة 3")
تأكد_يساوي(ف("star noon night summer the rocket level light"), "level", "حالة 4")
تأكد_يساوي(ف("bridge night jumps level orange silver bridge dog star"), "bridge", "حالة 5")
