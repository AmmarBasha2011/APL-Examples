# مثال 21169 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21169-words-exact-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar star"), ["ra"], "حالة 2")
تأكد_يساوي(ف("light forest item ocean silver tent"), ["oc", "li"], "حالة 3")
تأكد_يساوي(ف("apple stone over stone forest the loop kayak"), ["st", "st", "ka", "ap"], "حالة 4")
تأكد_يساوي(ف("jumps ocean winter code forest stone data"), ["st", "oc", "ju"], "حالة 5")
