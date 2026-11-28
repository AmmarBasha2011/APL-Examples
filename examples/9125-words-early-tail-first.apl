# مثال 9125 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر
# words filter early, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9125-words-early-tail-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana fox"), "anana", "حالة 2")
تأكد_يساوي(ف("orange fox jumps data moon"), "ox", "حالة 3")
تأكد_يساوي(ف("window moon purple jumps over rocket fox"), "umps", "حالة 4")
تأكد_يساوي(ف("window brown yellow list jumps tent summer"), "rown", "حالة 5")
