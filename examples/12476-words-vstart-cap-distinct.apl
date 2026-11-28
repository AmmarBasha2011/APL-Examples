# مثال 12476 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع عدد المختلف
# words filter vstart, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12476-words-vstart-cap-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree forest"), 0, "حالة 2")
تأكد_يساوي(ف("item tree apple kayak orange star"), 3, "حالة 3")
تأكد_يساوي(ف("banana quick noon night pencil tree"), 0, "حالة 4")
تأكد_يساوي(ف("fox forest night orange yellow tent moon"), 1, "حالة 5")
