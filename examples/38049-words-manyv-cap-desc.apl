# مثال 38049 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38049-words-manyv-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the loop"), ["Loop"], "حالة 2")
تأكد_يساوي(ف("rocket level radar fox stone item"), ["Stone", "Rocket", "Radar", "Level", "Item"], "حالة 3")
تأكد_يساوي(ف("yellow quick brown banana window quick"), ["Yellow", "Window", "Quick", "Quick", "Banana"], "حالة 4")
تأكد_يساوي(ف("stone yellow moon window summer forest window orange purple"), ["Yellow", "Window", "Window", "Summer", "Stone", "Purple", "Orange", "Moon", "Forest"], "حالة 5")
