# مثال 24378 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter exact, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24378-words-exact-stars-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "*radar*", "حالة 2")
تأكد_يساوي(ف("silver moon rocket forest quick item"), "*quick*", "حالة 3")
تأكد_يساوي(ف("market river jumps over light eye light rocket"), "*river*", "حالة 4")
تأكد_يساوي(ف("lazy planet night bridge kayak jumps forest level"), "*night*", "حالة 5")
