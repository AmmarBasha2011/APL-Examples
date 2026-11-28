# مثال 14648 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter late, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14648-words-late-tail-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), ["tar"], "حالة 2")
تأكد_يساوي(ف("fox night loop window"), ["indow", "ight"], "حالة 3")
تأكد_يساوي(ف("dog winter loop tent river stone"), ["tone", "iver", "inter", "ent"], "حالة 4")
تأكد_يساوي(ف("item brown winter code brown forest noon tree level"), ["ree", "oon", "inter"], "حالة 5")
