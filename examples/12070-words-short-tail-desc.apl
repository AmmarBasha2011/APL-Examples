# مثال 12070 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter short, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12070-words-short-tail-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet brown apple"), ["rown", "pple"], "حالة 2")
تأكد_يساوي(ف("brown bridge star winter"), ["tar", "rown"], "حالة 3")
تأكد_يساوي(ف("brown winter quick pencil quick"), ["uick", "uick", "rown"], "حالة 4")
تأكد_يساوي(ف("apple tree tree light forest purple pencil over tent"), ["ver", "ree", "ree", "pple", "ight", "ent"], "حالة 5")
