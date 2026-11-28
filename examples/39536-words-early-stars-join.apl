# مثال 39536 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter early, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39536-words-early-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter orange"), "", "حالة 2")
تأكد_يساوي(ف("dog silver star ocean"), "*dog*", "حالة 3")
تأكد_يساوي(ف("cloud market winter purple market fox"), "*cloud* *fox*", "حالة 4")
تأكد_يساوي(ف("garden noon brown tree orange orange"), "*garden* *brown*", "حالة 5")
