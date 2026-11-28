# مثال 36625 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع العدد
# words filter vend, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36625-words-vend-sortw-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star yellow"), 0, "حالة 2")
تأكد_يساوي(ف("quick river tent star dog"), 0, "حالة 3")
تأكد_يساوي(ف("eye banana orange the garden fox market summer"), 4, "حالة 4")
تأكد_يساوي(ف("the fox market the planet dog river rocket"), 2, "حالة 5")
