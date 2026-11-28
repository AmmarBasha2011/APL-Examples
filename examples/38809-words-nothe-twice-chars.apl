# مثال 38809 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال
# words filter nothe, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38809-words-nothe-twice-chars.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light"), 10, "حالة 2")
تأكد_يساوي(ف("jumps cloud stone jumps loop"), 48, "حالة 3")
تأكد_يساوي(ف("brown planet planet dog banana"), 52, "حالة 4")
تأكد_يساوي(ف("yellow quick list summer kayak cloud night"), 72, "حالة 5")
