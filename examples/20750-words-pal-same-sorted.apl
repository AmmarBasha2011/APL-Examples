# مثال 20750 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter pal, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20750-words-pal-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("dog river the code moon"), [], "حالة 3")
تأكد_يساوي(ف("the loop summer garden over winter night noon"), ["noon"], "حالة 4")
تأكد_يساوي(ف("radar stone moon pencil list cloud window night"), ["radar"], "حالة 5")
