# مثال 32708 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter manyv, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32708-words-manyv-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("jumps lazy apple rocket"), ["ELPPA", "TEKCOR"], "حالة 3")
تأكد_يساوي(ف("star silver code river tree forest level banana"), ["ANANAB", "EDOC", "EERT", "LEVEL", "REVIR", "REVLIS", "TSEROF"], "حالة 4")
تأكد_يساوي(ف("river dog star jumps orange window"), ["EGNARO", "REVIR", "WODNIW"], "حالة 5")
