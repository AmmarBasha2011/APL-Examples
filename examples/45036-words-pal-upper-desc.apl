# مثال 45036 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter pal, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45036-words-pal-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest lazy quick"), [], "حالة 2")
تأكد_يساوي(ف("orange winter quick noon radar"), ["RADAR", "NOON"], "حالة 3")
تأكد_يساوي(ف("ocean dog noon river kayak banana orange night"), ["NOON", "KAYAK"], "حالة 4")
تأكد_يساوي(ف("cloud window garden garden fox garden"), [], "حالة 5")
