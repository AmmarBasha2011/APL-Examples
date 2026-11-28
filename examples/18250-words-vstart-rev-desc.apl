# مثال 18250 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter vstart, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18250-words-vstart-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange fox ocean"), ["naeco", "egnaro"], "حالة 2")
تأكد_يساوي(ف("stone item over summer yellow lazy"), ["revo", "meti"], "حالة 3")
تأكد_يساوي(ف("star noon brown summer kayak bridge"), [], "حالة 4")
تأكد_يساوي(ف("forest level cloud bridge radar summer data rocket"), [], "حالة 5")
