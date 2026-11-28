# مثال 15035 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter uniq, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15035-words-uniq-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["ode"], "حالة 2")
تأكد_يساوي(ف("silver the noon noon"), ["he", "ilver"], "حالة 3")
تأكد_يساوي(ف("yellow planet level star cloud"), ["lanet", "loud", "tar"], "حالة 4")
تأكد_يساوي(ف("purple noon window over yellow light river moon orange"), ["ight", "range", "ver"], "حالة 5")
