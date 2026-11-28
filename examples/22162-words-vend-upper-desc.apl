# مثال 22162 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22162-words-vend-upper-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over bridge summer"), ["BRIDGE"], "حالة 2")
تأكد_يساوي(ف("brown tent brown bridge"), ["BRIDGE"], "حالة 3")
تأكد_يساوي(ف("cloud river window purple light river"), ["PURPLE"], "حالة 4")
تأكد_يساوي(ف("radar moon moon purple jumps apple"), ["PURPLE", "APPLE"], "حالة 5")
