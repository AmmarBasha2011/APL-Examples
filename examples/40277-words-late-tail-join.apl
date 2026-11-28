# مثال 40277 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter late, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40277-words-late-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "", "حالة 2")
تأكد_يساوي(ف("ocean apple tent summer quick"), "cean ent ummer uick", "حالة 3")
تأكد_يساوي(ف("yellow radar kayak market ocean level"), "ellow adar arket cean", "حالة 4")
تأكد_يساوي(ف("item lazy moon river market ocean"), "oon iver arket cean", "حالة 5")
