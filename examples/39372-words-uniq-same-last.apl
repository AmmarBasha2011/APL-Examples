# مثال 39372 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع آخر عنصر
# words filter uniq, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39372-words-uniq-same-last.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog garden winter"), "winter", "حالة 2")
تأكد_يساوي(ف("list quick brown tent summer dog"), "dog", "حالة 3")
تأكد_يساوي(ف("cloud moon apple the pencil loop apple"), "pencil", "حالة 4")
تأكد_يساوي(ف("yellow noon code dog radar pencil loop"), "pencil", "حالة 5")
