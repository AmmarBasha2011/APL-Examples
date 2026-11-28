# مثال 16313 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter vend, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16313-words-vend-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest apple"), 1, "حالة 2")
تأكد_يساوي(ف("cloud dog orange river"), 1, "حالة 3")
تأكد_يساوي(ف("winter item silver noon banana radar"), 1, "حالة 4")
تأكد_يساوي(ف("bridge orange stone silver noon garden night forest"), 3, "حالة 5")
