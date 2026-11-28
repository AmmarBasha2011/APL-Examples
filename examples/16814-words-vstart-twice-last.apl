# مثال 16814 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter vstart, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16814-words-vstart-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item rocket fox"), "itemitem", "حالة 2")
تأكد_يساوي(ف("window stone fox dog market rocket"), "", "حالة 3")
تأكد_يساوي(ف("purple radar summer bridge jumps moon light noon"), "", "حالة 4")
تأكد_يساوي(ف("pencil apple planet pencil quick tent the list market"), "appleapple", "حالة 5")
