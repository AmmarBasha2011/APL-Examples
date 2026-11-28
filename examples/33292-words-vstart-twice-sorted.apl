# مثال 33292 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter vstart, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33292-words-vstart-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), [], "حالة 2")
تأكد_يساوي(ف("brown night quick kayak ocean planet"), ["oceanocean"], "حالة 3")
تأكد_يساوي(ف("banana cloud orange radar kayak"), ["orangeorange"], "حالة 4")
تأكد_يساوي(ف("code summer cloud list tent winter code window"), [], "حالة 5")
