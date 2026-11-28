# مثال 28356 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع عدد المختلف
# words filter manyv, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28356-words-manyv-same-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river lazy"), 1, "حالة 2")
تأكد_يساوي(ف("river yellow level light forest"), 4, "حالة 3")
تأكد_يساوي(ف("noon quick apple level stone"), 5, "حالة 4")
تأكد_يساوي(ف("over the garden yellow the noon level market radar"), 7, "حالة 5")
