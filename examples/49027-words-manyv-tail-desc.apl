# مثال 49027 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49027-words-manyv-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange window"), ["range", "indow"], "حالة 2")
تأكد_يساوي(ف("light river cloud data market eye"), ["ye", "loud", "iver", "ata", "arket"], "حالة 3")
تأكد_يساوي(ف("the kayak forest lazy forest dog radar"), ["orest", "orest", "ayak", "adar"], "حالة 4")
تأكد_يساوي(ف("eye lazy eye forest river summer"), ["ye", "ye", "ummer", "orest", "iver"], "حالة 5")
