# مثال 9251 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter vstart, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9251-words-vstart-stars-first.apl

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
    لو w[0] في "aeiou":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "*apple*", "حالة 2")
تأكد_يساوي(ف("rocket tent quick yellow river"), "", "حالة 3")
تأكد_يساوي(ف("data summer bridge window bridge"), "", "حالة 4")
تأكد_يساوي(ف("over level tree moon night code market list yellow"), "*over*", "حالة 5")
