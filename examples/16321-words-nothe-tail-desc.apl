# مثال 16321 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16321-words-nothe-tail-desc.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver orange tent"), ["range", "ilver", "ent"], "حالة 2")
تأكد_يساوي(ف("tent list night banana"), ["ist", "ight", "ent", "anana"], "حالة 3")
تأكد_يساوي(ف("bridge silver purple river lazy the fox"), ["urple", "ridge", "ox", "iver", "ilver", "azy"], "حالة 4")
تأكد_يساوي(ف("brown winter lazy noon summer winter"), ["ummer", "rown", "oon", "inter", "inter", "azy"], "حالة 5")
