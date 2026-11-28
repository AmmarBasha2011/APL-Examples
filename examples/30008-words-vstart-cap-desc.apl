# مثال 30008 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter vstart, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30008-words-vstart-cap-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter code purple"), [], "حالة 2")
تأكد_يساوي(ف("summer the eye the"), ["Eye"], "حالة 3")
تأكد_يساوي(ف("noon window stone over loop apple jumps quick"), ["Over", "Apple"], "حالة 4")
تأكد_يساوي(ف("rocket code the tree yellow code light radar night"), [], "حالة 5")
