# مثال 25172 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter vend, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25172-words-vend-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon silver"), [], "حالة 2")
تأكد_يساوي(ف("market moon apple banana cloud"), ["anana", "pple"], "حالة 3")
تأكد_يساوي(ف("night apple river dog tree"), ["pple", "ree"], "حالة 4")
تأكد_يساوي(ف("rocket the dog garden forest cloud river banana banana"), ["anana", "anana", "he"], "حالة 5")
