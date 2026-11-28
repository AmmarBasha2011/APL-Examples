# مثال 9296 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال
# words filter vstart, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9296-words-vstart-len-chars.apl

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
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over data"), 1, "حالة 2")
تأكد_يساوي(ف("stone quick orange data yellow orange"), 2, "حالة 3")
تأكد_يساوي(ف("rocket kayak orange banana jumps market brown fox"), 1, "حالة 4")
تأكد_يساوي(ف("garden lazy tent radar night banana radar item window"), 1, "حالة 5")
