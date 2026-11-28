# مثال 38670 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter vstart, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38670-words-vstart-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown stone"), [], "حالة 2")
تأكد_يساوي(ف("the banana stone bridge kayak star"), [], "حالة 3")
تأكد_يساوي(ف("summer planet radar noon apple"), ["Apple"], "حالة 4")
تأكد_يساوي(ف("eye banana level list item level"), ["Eye", "Item"], "حالة 5")
