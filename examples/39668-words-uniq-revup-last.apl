# مثال 39668 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر
# words filter uniq, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39668-words-uniq-revup-last.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple jumps stone"), "ENOTS", "حالة 2")
تأكد_يساوي(ف("forest stone radar window dog"), "GOD", "حالة 3")
تأكد_يساوي(ف("banana the yellow item winter"), "RETNIW", "حالة 4")
تأكد_يساوي(ف("jumps cloud ocean quick list garden garden radar quick"), "KCIUQ", "حالة 5")
