# مثال 4927 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع العدد
# words filter vstart, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/4927-words-vstart-same-count.apl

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
      r.أضف(w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code radar silver"), 0, "حالة 2")
تأكد_يساوي(ف("loop bridge noon tent tent the"), 0, "حالة 3")
تأكد_يساوي(ف("item market cloud banana star"), 1, "حالة 4")
تأكد_يساوي(ف("planet purple lazy orange forest eye apple yellow river"), 3, "حالة 5")
