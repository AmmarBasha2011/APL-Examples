# مثال 37192 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع العدد
# words filter nothe, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37192-words-nothe-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent"), 1, "حالة 2")
تأكد_يساوي(ف("forest kayak river forest forest bridge"), 6, "حالة 3")
تأكد_يساوي(ف("radar river winter moon summer over"), 6, "حالة 4")
تأكد_يساوي(ف("tree bridge tree planet quick window forest purple pencil"), 9, "حالة 5")
