# مثال 86915 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter short, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/86915-words-short-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown tent light"), "TENT", "حالة 2")
تأكد_يساوي(ف("tent list eye lazy"), "TENT LIST EYE LAZY", "حالة 3")
تأكد_يساوي(ف("planet cloud the item kayak purple"), "THE ITEM", "حالة 4")
تأكد_يساوي(ف("the lazy fox data quick the"), "THE LAZY FOX DATA THE", "حالة 5")
