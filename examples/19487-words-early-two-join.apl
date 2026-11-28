# مثال 19487 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter early, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19487-words-early-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "", "حالة 2")
تأكد_يساوي(ف("fox level ocean night"), "fo le", "حالة 3")
تأكد_يساوي(ف("apple banana market star loop stone tree rocket"), "ap ba lo", "حالة 4")
تأكد_يساوي(ف("list apple tree garden ocean light"), "li ap ga li", "حالة 5")
