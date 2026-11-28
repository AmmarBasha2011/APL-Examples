# مثال 21947 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter late, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21947-words-late-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("apple summer quick rocket radar jumps"), ["KCIUQ", "RADAR", "REMMUS", "TEKCOR"], "حالة 3")
تأكد_يساوي(ف("bridge star list jumps forest garden jumps"), ["RATS"], "حالة 4")
تأكد_يساوي(ف("silver summer banana the kayak pencil"), ["EHT", "LICNEP", "REMMUS", "REVLIS"], "حالة 5")
