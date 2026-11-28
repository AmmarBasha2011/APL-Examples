# مثال 26941 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter vstart, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26941-words-vstart-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter list"), [], "حالة 2")
تأكد_يساوي(ف("cloud window rocket eye fox purple"), ["eye"], "حالة 3")
تأكد_يساوي(ف("bridge fox orange silver moon kayak"), ["orange"], "حالة 4")
تأكد_يساوي(ف("kayak winter dog code pencil the item bridge"), ["item"], "حالة 5")
