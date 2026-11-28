# مثال 38163 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الدمج من غير مسافة
# words filter pal, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38163-words-pal-last-cat.apl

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
    لو w == w[::-1]:
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the tent window"), "", "حالة 2")
تأكد_يساوي(ف("kayak tent star jumps moon light"), "k", "حالة 3")
تأكد_يساوي(ف("rocket data summer yellow noon jumps tree rocket"), "n", "حالة 4")
تأكد_يساوي(ف("apple radar tree yellow bridge lazy dog stone"), "r", "حالة 5")
