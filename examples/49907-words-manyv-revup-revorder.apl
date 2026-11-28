# مثال 49907 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter manyv, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49907-words-manyv-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star item loop"), ["POOL", "METI"], "حالة 2")
تأكد_يساوي(ف("forest silver garden eye"), ["EYE", "NEDRAG", "REVLIS", "TSEROF"], "حالة 3")
تأكد_يساوي(ف("summer orange bridge the brown eye list noon"), ["NOON", "EYE", "EGDIRB", "EGNARO", "REMMUS"], "حالة 4")
تأكد_يساوي(ف("purple loop garden loop fox fox cloud"), ["DUOLC", "POOL", "NEDRAG", "POOL", "ELPRUP"], "حالة 5")
