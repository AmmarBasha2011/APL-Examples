# مثال 13478 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter manyv, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13478-words-manyv-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy window"), ["dinoww"], "حالة 2")
تأكد_يساوي(ف("banana river apple fox radar"), ["aadrr", "aelpp", "eirrv", "aaabnn"], "حالة 3")
تأكد_يساوي(ف("jumps list river over yellow tent planet eye"), ["eey", "aelnpt", "ellowy", "eorv", "eirrv"], "حالة 4")
تأكد_يساوي(ف("the rocket tent apple noon forest river cloud"), ["cdlou", "eirrv", "eforst", "nnoo", "aelpp", "cekort"], "حالة 5")
