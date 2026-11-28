# مثال 49956 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter evlen, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49956-words-evlen-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item night"), ["itemitem"], "حالة 2")
تأكد_يساوي(ف("tent forest yellow rocket lazy"), ["forestforest", "lazylazy", "rocketrocket", "tenttent", "yellowyellow"], "حالة 3")
تأكد_يساوي(ف("winter moon banana planet silver banana rocket cloud"), ["bananabanana", "bananabanana", "moonmoon", "planetplanet", "rocketrocket", "silversilver", "winterwinter"], "حالة 4")
تأكد_يساوي(ف("over rocket light fox purple bridge purple"), ["bridgebridge", "overover", "purplepurple", "purplepurple", "rocketrocket"], "حالة 5")
