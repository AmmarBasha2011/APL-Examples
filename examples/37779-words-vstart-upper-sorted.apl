# مثال 37779 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter vstart, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37779-words-vstart-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), [], "حالة 2")
تأكد_يساوي(ف("purple silver dog bridge item the"), ["ITEM"], "حالة 3")
تأكد_يساوي(ف("noon list market market brown summer"), [], "حالة 4")
تأكد_يساوي(ف("ocean night night lazy cloud river"), ["OCEAN"], "حالة 5")
