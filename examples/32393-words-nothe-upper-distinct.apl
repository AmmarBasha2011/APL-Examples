# مثال 32393 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter nothe, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32393-words-nothe-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog orange"), 2, "حالة 2")
تأكد_يساوي(ف("night summer star brown item radar"), 6, "حالة 3")
تأكد_يساوي(ف("banana star market loop rocket"), 5, "حالة 4")
تأكد_يساوي(ف("brown apple orange over kayak stone"), 6, "حالة 5")
