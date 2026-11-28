# مثال 28056 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter exact, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28056-words-exact-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data kayak"), "", "حالة 2")
تأكد_يساوي(ف("level radar forest forest"), "FOREST", "حالة 3")
تأكد_يساوي(ف("code kayak brown over pencil stone window pencil"), "PENCIL", "حالة 4")
تأكد_يساوي(ف("list lazy lazy yellow quick cloud river bridge apple"), "BRIDGE", "حالة 5")
