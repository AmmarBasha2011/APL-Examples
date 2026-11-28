# مثال 23399 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي
# words filter late, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23399-words-late-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree forest"), ["EERT"], "حالة 2")
تأكد_يساوي(ف("kayak item apple tree planet"), ["TENALP", "EERT"], "حالة 3")
تأكد_يساوي(ف("the fox night apple level over"), ["THGIN", "REVO", "EHT"], "حالة 4")
تأكد_يساوي(ف("cloud dog kayak rocket orange dog purple fox"), ["TEKCOR", "ELPRUP", "EGNARO"], "حالة 5")
