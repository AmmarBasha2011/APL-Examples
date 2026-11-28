# مثال 32109 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر
# words filter vstart, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32109-words-vstart-sortw-last.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox fox stone"), "", "حالة 2")
تأكد_يساوي(ف("garden over winter moon cloud"), "eorv", "حالة 3")
تأكد_يساوي(ف("quick code the winter rocket"), "", "حالة 4")
تأكد_يساوي(ف("planet list silver orange rocket fox winter code quick"), "aegnor", "حالة 5")
