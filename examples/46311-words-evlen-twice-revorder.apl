# مثال 46311 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter evlen, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46311-words-evlen-twice-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item data loop"), ["looploop", "datadata", "itemitem"], "حالة 2")
تأكد_يساوي(ف("star silver dog cloud"), ["silversilver", "starstar"], "حالة 3")
تأكد_يساوي(ف("summer summer code moon dog kayak"), ["moonmoon", "codecode", "summersummer", "summersummer"], "حالة 4")
تأكد_يساوي(ف("noon rocket kayak kayak stone orange"), ["orangeorange", "rocketrocket", "noonnoon"], "حالة 5")
