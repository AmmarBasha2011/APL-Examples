# مثال 19918 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع العدد
# words filter early, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19918-words-early-tail-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil tree code"), 1, "حالة 2")
تأكد_يساوي(ف("item radar fox apple over"), 3, "حالة 3")
تأكد_يساوي(ف("orange ocean market loop silver jumps item"), 3, "حالة 4")
تأكد_يساوي(ف("orange loop forest window data orange stone"), 3, "حالة 5")
