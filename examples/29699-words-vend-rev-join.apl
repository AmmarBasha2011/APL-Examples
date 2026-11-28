# مثال 29699 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter vend, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29699-words-vend-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item over"), "", "حالة 2")
تأكد_يساوي(ف("tent banana planet apple cloud noon"), "ananab elppa", "حالة 3")
تأكد_يساوي(ف("list river tree over planet pencil cloud window"), "eert", "حالة 4")
تأكد_يساوي(ف("pencil forest item star bridge river apple level"), "egdirb elppa", "حالة 5")
