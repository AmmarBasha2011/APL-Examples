# مثال 47981 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47981-words-evlen-twice-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple"), ["purplepurple"], "حالة 2")
تأكد_يساوي(ف("moon data jumps planet loop"), ["planetplanet", "moonmoon", "looploop", "datadata"], "حالة 3")
تأكد_يساوي(ف("pencil bridge data the summer"), ["summersummer", "pencilpencil", "datadata", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("bridge ocean apple orange apple planet cloud planet purple"), ["purplepurple", "planetplanet", "planetplanet", "orangeorange", "bridgebridge"], "حالة 5")
