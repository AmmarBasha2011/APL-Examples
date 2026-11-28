# مثال 22680 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع مجموع الأطوال
# words filter vstart, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22680-words-vstart-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code jumps"), 0, "حالة 2")
تأكد_يساوي(ف("market kayak river list"), 0, "حالة 3")
تأكد_يساوي(ف("planet kayak jumps winter stone tree orange"), 1, "حالة 4")
تأكد_يساوي(ف("rocket kayak summer loop ocean light the orange purple"), 2, "حالة 5")
