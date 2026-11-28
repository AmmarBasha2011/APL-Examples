# مثال 38962 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter manyv, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38962-words-manyv-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple the tent"), ["pu"], "حالة 2")
تأكد_يساوي(ف("bridge bridge cloud level yellow"), ["br", "br", "cl", "le", "ye"], "حالة 3")
تأكد_يساوي(ف("winter garden purple item brown level fox noon"), ["ga", "it", "le", "no", "pu", "wi"], "حالة 4")
تأكد_يساوي(ف("dog banana quick ocean level planet level item eye"), ["ba", "ey", "it", "le", "le", "oc", "pl", "qu"], "حالة 5")
