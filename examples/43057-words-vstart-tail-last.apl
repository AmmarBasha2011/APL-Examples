# مثال 43057 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر
# words filter vstart, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43057-words-vstart-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window eye forest"), "ye", "حالة 2")
تأكد_يساوي(ف("winter purple night noon dog"), "", "حالة 3")
تأكد_يساوي(ف("silver tree tent data yellow orange banana"), "range", "حالة 4")
تأكد_يساوي(ف("apple rocket silver river star apple fox"), "pple", "حالة 5")
