# مثال 49228 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter nothe, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49228-words-nothe-upper-sorted.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), ["EYE"], "حالة 2")
تأكد_يساوي(ف("cloud lazy tent banana"), ["BANANA", "CLOUD", "LAZY", "TENT"], "حالة 3")
تأكد_يساوي(ف("jumps level noon lazy lazy ocean banana radar"), ["BANANA", "JUMPS", "LAZY", "LAZY", "LEVEL", "NOON", "OCEAN", "RADAR"], "حالة 4")
تأكد_يساوي(ف("noon light orange purple light item level level bridge"), ["BRIDGE", "ITEM", "LEVEL", "LEVEL", "LIGHT", "LIGHT", "NOON", "ORANGE", "PURPLE"], "حالة 5")
