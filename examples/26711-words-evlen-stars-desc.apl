# مثال 26711 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26711-words-evlen-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the star"), ["*star*"], "حالة 2")
تأكد_يساوي(ف("light moon jumps garden"), ["*moon*", "*garden*"], "حالة 3")
تأكد_يساوي(ف("item loop loop light cloud kayak night"), ["*loop*", "*loop*", "*item*"], "حالة 4")
تأكد_يساوي(ف("cloud light purple planet silver the rocket tent"), ["*tent*", "*silver*", "*rocket*", "*purple*", "*planet*"], "حالة 5")
