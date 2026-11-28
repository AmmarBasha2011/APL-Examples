# مثال 35245 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter short, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35245-words-short-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), [], "حالة 2")
تأكد_يساوي(ف("apple forest over the"), ["*the*", "*over*"], "حالة 3")
تأكد_يساوي(ف("planet brown market kayak rocket tree eye stone"), ["*tree*", "*eye*"], "حالة 4")
تأكد_يساوي(ف("jumps lazy list night over night cloud noon market"), ["*over*", "*noon*", "*list*", "*lazy*"], "حالة 5")
