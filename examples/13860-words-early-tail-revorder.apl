# مثال 13860 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter early, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13860-words-early-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon star summer"), [], "حالة 2")
تأكد_يساوي(ف("light level river ocean"), ["evel", "ight"], "حالة 3")
تأكد_يساوي(ف("banana level ocean summer market winter banana"), ["anana", "evel", "anana"], "حالة 4")
تأكد_يساوي(ف("code light moon dog bridge bridge item"), ["tem", "ridge", "ridge", "og", "ight", "ode"], "حالة 5")
