# مثال 25653 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter late, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25653-words-late-rev-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the summer"), ["remmus", "eht"], "حالة 2")
تأكد_يساوي(ف("the bridge pencil banana rocket"), ["tekcor", "licnep", "eht"], "حالة 3")
تأكد_يساوي(ف("level yellow purple orange orange radar over dog"), ["wolley", "revo", "radar", "elprup", "egnaro", "egnaro"], "حالة 4")
تأكد_يساوي(ف("jumps lazy level data forest cloud kayak bridge stone"), ["enots"], "حالة 5")
