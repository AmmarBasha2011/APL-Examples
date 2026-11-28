# مثال 46499 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف
# words filter vstart, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46499-words-vstart-revup-distinct.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the"), 0, "حالة 2")
تأكد_يساوي(ف("yellow apple level window"), 1, "حالة 3")
تأكد_يساوي(ف("brown market pencil ocean night"), 1, "حالة 4")
تأكد_يساوي(ف("orange bridge winter level yellow eye loop market"), 2, "حالة 5")
