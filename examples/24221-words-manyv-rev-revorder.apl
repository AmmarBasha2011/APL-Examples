# مثال 24221 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter manyv, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24221-words-manyv-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), ["kciuq"], "حالة 2")
تأكد_يساوي(ف("eye stone cloud dog window"), ["wodniw", "duolc", "enots", "eye"], "حالة 3")
تأكد_يساوي(ف("silver bridge loop tent moon cloud apple bridge"), ["egdirb", "elppa", "duolc", "noom", "pool", "egdirb", "revlis"], "حالة 4")
تأكد_يساوي(ف("rocket ocean noon eye window list ocean"), ["naeco", "wodniw", "eye", "noon", "naeco", "tekcor"], "حالة 5")
