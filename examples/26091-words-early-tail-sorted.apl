# مثال 26091 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter early, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26091-words-early-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night pencil"), [], "حالة 2")
تأكد_يساوي(ف("forest pencil jumps jumps garden"), ["arden", "orest", "umps", "umps"], "حالة 3")
تأكد_يساوي(ف("bridge noon night rocket apple cloud star"), ["loud", "pple", "ridge"], "حالة 4")
تأكد_يساوي(ف("window river planet radar moon purple river"), [], "حالة 5")
