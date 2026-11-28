# مثال 10636 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter uniq, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10636-words-uniq-stars-first.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest summer"), "*forest*", "حالة 2")
تأكد_يساوي(ف("item garden yellow data purple orange"), "*item*", "حالة 3")
تأكد_يساوي(ف("cloud silver radar tree banana night moon market"), "*cloud*", "حالة 4")
تأكد_يساوي(ف("code tent ocean silver loop planet winter dog night"), "*code*", "حالة 5")
