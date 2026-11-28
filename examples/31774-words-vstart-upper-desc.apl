# مثال 31774 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter vstart, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31774-words-vstart-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market garden"), [], "حالة 2")
تأكد_يساوي(ف("dog banana night brown tent"), [], "حالة 3")
تأكد_يساوي(ف("star planet eye forest forest list lazy"), ["EYE"], "حالة 4")
تأكد_يساوي(ف("jumps apple summer star pencil silver code loop garden"), ["APPLE"], "حالة 5")
