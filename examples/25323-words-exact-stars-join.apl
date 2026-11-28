# مثال 25323 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter exact, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25323-words-exact-stars-join.apl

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
    لو طول(w) == 5:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "", "حالة 2")
تأكد_يساوي(ف("radar tent night list"), "*radar* *night*", "حالة 3")
تأكد_يساوي(ف("summer lazy stone dog loop tree winter noon"), "*stone*", "حالة 4")
تأكد_يساوي(ف("banana cloud level lazy dog purple quick"), "*cloud* *level* *quick*", "حالة 5")
