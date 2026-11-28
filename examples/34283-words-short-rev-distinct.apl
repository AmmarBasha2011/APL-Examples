# مثال 34283 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter short, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34283-words-short-rev-distinct.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star garden"), 1, "حالة 2")
تأكد_يساوي(ف("moon fox orange summer data purple"), 3, "حالة 3")
تأكد_يساوي(ف("eye level light banana summer"), 1, "حالة 4")
تأكد_يساوي(ف("garden item orange brown over rocket winter banana the"), 3, "حالة 5")
