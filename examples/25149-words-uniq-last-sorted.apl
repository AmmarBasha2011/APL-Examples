# مثال 25149 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter uniq, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25149-words-uniq-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light dog star"), ["g", "r", "t"], "حالة 2")
تأكد_يساوي(ف("forest cloud purple noon"), ["d", "t"], "حالة 3")
تأكد_يساوي(ف("garden planet lazy purple star noon fox"), ["n", "r", "t", "x", "y"], "حالة 4")
تأكد_يساوي(ف("pencil star loop silver river over radar apple"), ["l", "r", "r", "r"], "حالة 5")
