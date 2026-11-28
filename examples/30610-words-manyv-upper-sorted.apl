# مثال 30610 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter manyv, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30610-words-manyv-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), ["WINDOW"], "حالة 2")
تأكد_يساوي(ف("kayak banana stone lazy"), ["BANANA", "KAYAK", "STONE"], "حالة 3")
تأكد_يساوي(ف("item market apple dog dog stone tent"), ["APPLE", "ITEM", "MARKET", "STONE"], "حالة 4")
تأكد_يساوي(ف("light star brown banana quick brown"), ["BANANA", "QUICK"], "حالة 5")
