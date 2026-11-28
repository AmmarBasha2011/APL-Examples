# مثال 18143 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter evlen, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18143-words-evlen-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone cloud tree"), "TREE", "حالة 2")
تأكد_يساوي(ف("the over item list cloud planet"), "OVER ITEM LIST PLANET", "حالة 3")
تأكد_يساوي(ف("tent purple window rocket fox radar"), "TENT PURPLE WINDOW ROCKET", "حالة 4")
تأكد_يساوي(ف("apple fox loop star winter apple market"), "LOOP STAR WINTER MARKET", "حالة 5")
