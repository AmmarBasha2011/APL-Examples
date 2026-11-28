# مثال 13337 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر
# words filter exact, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13337-words-exact-revup-first.apl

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
    لو طول(w) == 3:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the forest"), "EHT", "حالة 2")
تأكد_يساوي(ف("brown kayak tent jumps jumps lazy"), "", "حالة 3")
تأكد_يساوي(ف("forest fox summer loop stone silver garden kayak"), "XOF", "حالة 4")
تأكد_يساوي(ف("silver apple cloud kayak moon the jumps"), "EHT", "حالة 5")
