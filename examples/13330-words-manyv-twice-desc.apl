# مثال 13330 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13330-words-manyv-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer planet summer"), ["summersummer", "summersummer", "planetplanet"], "حالة 2")
تأكد_يساوي(ف("noon noon tree code kayak list"), ["treetree", "noonnoon", "noonnoon", "kayakkayak", "codecode"], "حالة 3")
تأكد_يساوي(ف("item dog code river jumps item night"), ["riverriver", "itemitem", "itemitem", "codecode"], "حالة 4")
تأكد_يساوي(ف("river the night moon item river market"), ["riverriver", "riverriver", "moonmoon", "marketmarket", "itemitem"], "حالة 5")
