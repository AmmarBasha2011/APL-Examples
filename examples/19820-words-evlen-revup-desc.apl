# مثال 19820 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19820-words-evlen-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver eye winter"), ["REVLIS", "RETNIW"], "حالة 2")
تأكد_يساوي(ف("garden moon fox over list item"), ["TSIL", "REVO", "NOOM", "NEDRAG", "METI"], "حالة 3")
تأكد_يساوي(ف("the kayak purple yellow banana ocean"), ["WOLLEY", "ELPRUP", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("moon item garden light bridge planet"), ["TENALP", "NOOM", "NEDRAG", "METI", "EGDIRB"], "حالة 5")
