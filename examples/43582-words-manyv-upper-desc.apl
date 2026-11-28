# مثال 43582 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43582-words-manyv-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("river quick bridge radar"), ["RIVER", "RADAR", "QUICK", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("garden brown tree jumps list winter cloud code"), ["WINTER", "TREE", "GARDEN", "CODE", "CLOUD"], "حالة 4")
تأكد_يساوي(ف("summer river list cloud ocean code dog purple"), ["SUMMER", "RIVER", "PURPLE", "OCEAN", "CODE", "CLOUD"], "حالة 5")
