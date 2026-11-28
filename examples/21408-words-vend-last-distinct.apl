# مثال 21408 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع عدد المختلف
# words filter vend, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21408-words-vend-last-distinct.apl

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
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data rocket"), 1, "حالة 2")
تأكد_يساوي(ف("river radar apple apple item"), 1, "حالة 3")
تأكد_يساوي(ف("item rocket brown code market stone jumps tree"), 1, "حالة 4")
تأكد_يساوي(ف("orange planet cloud item loop winter data tent"), 2, "حالة 5")
