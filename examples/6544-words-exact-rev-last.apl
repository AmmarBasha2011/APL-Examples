# مثال 6544 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع آخر عنصر
# words filter exact, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6544-words-exact-rev-last.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket forest yellow"), "wolley", "حالة 2")
تأكد_يساوي(ف("tree summer ocean planet rocket yellow"), "wolley", "حالة 3")
تأكد_يساوي(ف("quick purple loop ocean apple radar summer"), "remmus", "حالة 4")
تأكد_يساوي(ف("yellow light star list pencil garden data planet tree"), "tenalp", "حالة 5")
