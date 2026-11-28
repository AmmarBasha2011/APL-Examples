# مثال 33895 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33895-words-vend-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox tent pencil"), [], "حالة 2")
تأكد_يساوي(ف("night light apple jumps lazy level"), ["appleapple"], "حالة 3")
تأكد_يساوي(ف("kayak orange tree yellow tent planet banana market"), ["treetree", "orangeorange", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("stone cloud dog window market banana purple list"), ["stonestone", "purplepurple", "bananabanana"], "حالة 5")
