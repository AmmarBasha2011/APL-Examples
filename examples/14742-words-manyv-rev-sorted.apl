# مثال 14742 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter manyv, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14742-words-manyv-rev-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data yellow"), ["atad", "wolley"], "حالة 2")
تأكد_يساوي(ف("lazy planet brown market"), ["tekram", "tenalp"], "حالة 3")
تأكد_يساوي(ف("orange dog market apple quick dog data"), ["atad", "egnaro", "elppa", "kciuq", "tekram"], "حالة 4")
تأكد_يساوي(ف("winter forest banana moon star rocket"), ["ananab", "noom", "retniw", "tekcor", "tserof"], "حالة 5")
