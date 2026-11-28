# مثال 30924 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter manyv, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30924-words-manyv-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), ["level"], "حالة 2")
تأكد_يساوي(ف("apple noon star banana"), ["apple", "banana", "noon"], "حالة 3")
تأكد_يساوي(ف("list rocket quick list tent"), ["quick", "rocket"], "حالة 4")
تأكد_يساوي(ف("brown tent noon night rocket the list ocean"), ["noon", "ocean", "rocket"], "حالة 5")
