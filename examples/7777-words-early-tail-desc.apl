# مثال 7777 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter early, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7777-words-early-tail-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["ridge"], "حالة 2")
تأكد_يساوي(ف("yellow summer quick level"), ["evel"], "حالة 3")
تأكد_يساوي(ف("market orange light stone lazy tent ocean level"), ["ight", "evel", "azy"], "حالة 4")
تأكد_يساوي(ف("tent the star code brown yellow jumps light brown"), ["umps", "rown", "rown", "ode", "ight"], "حالة 5")
