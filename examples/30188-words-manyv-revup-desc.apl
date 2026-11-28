# مثال 30188 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30188-words-manyv-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["EDOC"], "حالة 2")
تأكد_يساوي(ف("banana eye over tent list bridge"), ["REVO", "EYE", "EGDIRB", "ANANAB"], "حالة 3")
تأكد_يساوي(ف("banana forest summer star winter market"), ["TSEROF", "TEKRAM", "RETNIW", "REMMUS", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("jumps orange tent fox light code yellow"), ["WOLLEY", "EGNARO", "EDOC"], "حالة 5")
