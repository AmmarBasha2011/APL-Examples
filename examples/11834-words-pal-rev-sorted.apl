# مثال 11834 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter pal, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11834-words-pal-rev-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), [], "حالة 2")
تأكد_يساوي(ف("dog night fox purple level"), ["level"], "حالة 3")
تأكد_يساوي(ف("jumps code quick rocket winter silver summer"), [], "حالة 4")
تأكد_يساوي(ف("fox loop river tent quick summer eye"), ["eye"], "حالة 5")
