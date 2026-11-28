# مثال 32912 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع العدد
# words filter nothe, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32912-words-nothe-two-count.apl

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
    لو w != "the":
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow window"), 2, "حالة 2")
تأكد_يساوي(ف("bridge tent eye tent ocean"), 5, "حالة 3")
تأكد_يساوي(ف("cloud rocket market radar quick item pencil"), 7, "حالة 4")
تأكد_يساوي(ف("forest light window garden window eye jumps rocket kayak"), 9, "حالة 5")
