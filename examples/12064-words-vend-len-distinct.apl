# مثال 12064 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع عدد المختلف
# words filter vend, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12064-words-vend-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow"), 0, "حالة 2")
تأكد_يساوي(ف("window brown data winter river item"), 1, "حالة 3")
تأكد_يساوي(ف("forest planet summer over list item"), 0, "حالة 4")
تأكد_يساوي(ف("dog noon purple silver the noon quick orange"), 2, "حالة 5")
