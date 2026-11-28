# مثال 47244 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter vstart, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47244-words-vstart-two-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["it"], "حالة 2")
تأكد_يساوي(ف("planet tree silver river"), [], "حالة 3")
تأكد_يساوي(ف("dog tree summer dog silver list star radar"), [], "حالة 4")
تأكد_يساوي(ف("garden loop rocket brown eye orange item over stone"), ["ey", "it", "or", "ov"], "حالة 5")
