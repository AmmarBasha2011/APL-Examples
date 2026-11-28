# مثال 25268 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25268-words-manyv-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), ["su"], "حالة 2")
تأكد_يساوي(ف("purple lazy market loop"), ["pu", "ma", "lo"], "حالة 3")
تأكد_يساوي(ف("market planet data tree radar market light"), ["tr", "ra", "pl", "ma", "ma", "da"], "حالة 4")
تأكد_يساوي(ف("tree garden data fox yellow eye banana quick"), ["ye", "tr", "qu", "ga", "ey", "da", "ba"], "حالة 5")
