# مثال 38436 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38436-words-vend-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye tent jumps"), ["e"], "حالة 2")
تأكد_يساوي(ف("data level lazy fox garden bridge"), ["d", "b"], "حالة 3")
تأكد_يساوي(ف("lazy cloud fox item window silver"), [], "حالة 4")
تأكد_يساوي(ف("forest summer bridge planet light loop eye"), ["e", "b"], "حالة 5")
