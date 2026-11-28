# مثال 40377 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40377-words-vend-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), [], "حالة 2")
تأكد_يساوي(ف("list data radar data rocket kayak"), ["a", "a"], "حالة 3")
تأكد_يساوي(ف("brown window loop window orange"), ["e"], "حالة 4")
تأكد_يساوي(ف("kayak purple moon window orange orange eye yellow"), ["e", "e", "e", "e"], "حالة 5")
