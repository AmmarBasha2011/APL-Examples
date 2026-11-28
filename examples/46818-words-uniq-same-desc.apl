# مثال 46818 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46818-words-uniq-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud star fox"), ["star", "fox", "cloud"], "حالة 2")
تأكد_يساوي(ف("star data item light apple"), ["star", "light", "item"], "حالة 3")
تأكد_يساوي(ف("bridge stone yellow apple rocket tree"), ["stone", "rocket", "bridge"], "حالة 4")
تأكد_يساوي(ف("code night bridge the loop quick cloud"), ["the", "quick", "night", "code", "cloud", "bridge"], "حالة 5")
