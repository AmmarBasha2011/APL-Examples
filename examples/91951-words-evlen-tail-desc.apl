# مثال 91951 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/91951-words-evlen-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange ocean market"), ["range", "arket"], "حالة 2")
تأكد_يساوي(ف("ocean river light silver cloud"), ["ilver"], "حالة 3")
تأكد_يساوي(ف("over moon eye brown silver kayak"), ["ver", "oon", "ilver"], "حالة 4")
تأكد_يساوي(ف("noon summer night rocket kayak jumps pencil purple the"), ["urple", "ummer", "oon", "ocket", "encil"], "حالة 5")
