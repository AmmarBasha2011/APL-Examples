# مثال 8994 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter early, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8994-words-early-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon star"), "", "حالة 2")
تأكد_يساوي(ف("level window orange dog over"), "l g", "حالة 3")
تأكد_يساوي(ف("data list dog rocket brown light"), "a t g n t", "حالة 4")
تأكد_يساوي(ف("pencil silver moon fox brown star bridge ocean"), "x n e", "حالة 5")
