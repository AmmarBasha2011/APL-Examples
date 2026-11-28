# مثال 33600 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف
# words filter exact, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33600-words-exact-stars-distinct.apl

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
    لو طول(w) == 4:
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market"), 0, "حالة 2")
تأكد_يساوي(ف("summer bridge moon the loop"), 2, "حالة 3")
تأكد_يساوي(ف("river lazy pencil market market dog"), 1, "حالة 4")
تأكد_يساوي(ف("data loop light tree brown tent rocket data item"), 5, "حالة 5")
