# مثال 21181 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع العدد
# words filter vstart, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21181-words-vstart-cap-count.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick yellow"), 0, "حالة 2")
تأكد_يساوي(ف("loop noon rocket silver"), 0, "حالة 3")
تأكد_يساوي(ف("brown kayak ocean bridge apple summer light"), 2, "حالة 4")
تأكد_يساوي(ف("market market rocket light over quick night code banana"), 1, "حالة 5")
