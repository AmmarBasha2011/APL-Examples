# مثال 23421 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter vend, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23421-words-vend-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver list star"), "", "حالة 2")
تأكد_يساوي(ف("purple moon stone ocean"), "elppru enost", "حالة 3")
تأكد_يساوي(ف("radar fox apple yellow item bridge"), "aelpp bdegir", "حالة 4")
تأكد_يساوي(ف("market dog river pencil yellow bridge lazy dog"), "bdegir", "حالة 5")
