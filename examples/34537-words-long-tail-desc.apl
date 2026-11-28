# مثال 34537 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter long, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34537-words-long-tail-desc.apl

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
    لو طول(w) > 5:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["range"], "حالة 2")
تأكد_يساوي(ف("brown garden yellow bridge"), ["ridge", "ellow", "arden"], "حالة 3")
تأكد_يساوي(ف("moon pencil list tree noon"), ["encil"], "حالة 4")
تأكد_يساوي(ف("apple silver over tent code data window"), ["indow", "ilver"], "حالة 5")
