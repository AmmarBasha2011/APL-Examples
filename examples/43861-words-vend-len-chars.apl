# مثال 43861 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال
# words filter vend, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43861-words-vend-len-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star tree window"), 1, "حالة 2")
تأكد_يساوي(ف("dog eye tree ocean quick"), 2, "حالة 3")
تأكد_يساوي(ف("apple lazy planet cloud list fox bridge code"), 3, "حالة 4")
تأكد_يساوي(ف("eye purple winter fox cloud data eye the tent"), 5, "حالة 5")
