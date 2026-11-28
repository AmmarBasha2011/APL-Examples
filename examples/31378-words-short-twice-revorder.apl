# مثال 31378 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter short, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31378-words-short-twice-revorder.apl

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
    لو طول(w) < 4:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana yellow level"), [], "حالة 2")
تأكد_يساوي(ف("tree jumps rocket level the"), ["thethe"], "حالة 3")
تأكد_يساوي(ف("kayak bridge fox river night"), ["foxfox"], "حالة 4")
تأكد_يساوي(ف("loop level banana loop eye window forest"), ["eyeeye"], "حالة 5")
