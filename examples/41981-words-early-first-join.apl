# مثال 41981 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الدمج بمسافة
# words filter early, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41981-words-early-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye code kayak"), "e c k", "حالة 2")
تأكد_يساوي(ف("level orange ocean fox"), "l f", "حالة 3")
تأكد_يساوي(ف("forest market lazy over radar jumps"), "f l j", "حالة 4")
تأكد_يساوي(ف("apple market cloud forest star cloud bridge"), "a c f c b", "حالة 5")
