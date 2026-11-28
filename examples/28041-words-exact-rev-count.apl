# مثال 28041 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق عكس الكلمة، ونطلع العدد
# words filter exact, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28041-words-exact-rev-count.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop"), 0, "حالة 2")
تأكد_يساوي(ف("data forest list purple loop rocket"), 0, "حالة 3")
تأكد_يساوي(ف("pencil ocean window tree light apple fox market"), 3, "حالة 4")
تأكد_يساوي(ف("silver night apple jumps dog window star jumps"), 4, "حالة 5")
