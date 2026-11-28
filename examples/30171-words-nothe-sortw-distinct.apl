# مثال 30171 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف
# words filter nothe, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30171-words-nothe-sortw-distinct.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange cloud"), 2, "حالة 2")
تأكد_يساوي(ف("purple tree loop level winter summer"), 6, "حالة 3")
تأكد_يساوي(ف("brown the winter river jumps river brown"), 4, "حالة 4")
تأكد_يساوي(ف("loop eye stone radar star star jumps list"), 7, "حالة 5")
