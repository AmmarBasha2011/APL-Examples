# مثال 35881 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter manyv, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35881-words-manyv-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar stone cloud"), "RADAR STONE CLOUD", "حالة 2")
تأكد_يساوي(ف("river loop over planet silver code"), "RIVER LOOP OVER PLANET SILVER CODE", "حالة 3")
تأكد_يساوي(ف("rocket fox banana silver kayak night summer"), "ROCKET BANANA SILVER KAYAK SUMMER", "حالة 4")
تأكد_يساوي(ف("bridge window market tree market jumps data"), "BRIDGE WINDOW MARKET TREE MARKET DATA", "حالة 5")
