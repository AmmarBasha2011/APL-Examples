# مثال 36522 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36522-words-uniq-tail-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code light fox"), ["ox", "ode", "ight"], "حالة 2")
تأكد_يساوي(ف("list fox cloud radar"), ["ox", "loud", "ist"], "حالة 3")
تأكد_يساوي(ف("stone summer over pencil loop brown code"), ["ver", "tone", "rown", "ode", "encil"], "حالة 4")
تأكد_يساوي(ف("list code orange window apple purple"), ["range", "ode", "ist"], "حالة 5")
