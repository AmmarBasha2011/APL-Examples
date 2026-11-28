# مثال 9782 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter uniq, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9782-words-uniq-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["tserof"], "حالة 2")
تأكد_يساوي(ف("eye radar tree ocean window planet"), ["naeco", "tenalp"], "حالة 3")
تأكد_يساوي(ف("planet lazy code summer list"), ["edoc", "tenalp", "tsil", "yzal"], "حالة 4")
تأكد_يساوي(ف("window tree banana purple level radar dog orange"), ["egnaro", "god"], "حالة 5")
