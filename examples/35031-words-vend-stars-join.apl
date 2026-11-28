# مثال 35031 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter vend, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35031-words-vend-stars-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick rocket"), "", "حالة 2")
تأكد_يساوي(ف("night market forest river banana"), "*banana*", "حالة 3")
تأكد_يساوي(ف("radar tent moon yellow bridge brown"), "*bridge*", "حالة 4")
تأكد_يساوي(ف("quick noon apple code list banana"), "*apple* *code* *banana*", "حالة 5")
