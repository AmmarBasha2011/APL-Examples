# مثال 42043 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter vend, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42043-words-vend-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown bridge"), ["EGDIRB"], "حالة 2")
تأكد_يساوي(ف("the the fox dog banana"), ["ANANAB", "EHT", "EHT"], "حالة 3")
تأكد_يساوي(ف("silver level rocket the eye winter data"), ["ATAD", "EHT", "EYE"], "حالة 4")
تأكد_يساوي(ف("bridge light winter apple kayak noon stone pencil garden"), ["EGDIRB", "ELPPA", "ENOTS"], "حالة 5")
