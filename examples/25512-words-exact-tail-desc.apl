# مثال 25512 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25512-words-exact-tail-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market brown night"), ["rown", "ight"], "حالة 2")
تأكد_يساوي(ف("night tent rocket night list garden"), ["ight", "ight"], "حالة 3")
تأكد_يساوي(ف("light yellow winter pencil brown"), ["rown", "ight"], "حالة 4")
تأكد_يساوي(ف("quick cloud list ocean silver lazy cloud"), ["uick", "loud", "loud", "cean"], "حالة 5")
