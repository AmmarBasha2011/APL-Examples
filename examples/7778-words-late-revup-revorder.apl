# مثال 7778 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter late, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7778-words-late-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar item"), ["RADAR"], "حالة 2")
تأكد_يساوي(ف("tent ocean lazy tree"), ["EERT", "NAECO", "TNET"], "حالة 3")
تأكد_يساوي(ف("ocean star pencil winter code summer fox"), ["REMMUS", "RETNIW", "LICNEP", "RATS", "NAECO"], "حالة 4")
تأكد_يساوي(ف("apple forest planet fox moon rocket"), ["TEKCOR", "NOOM", "TENALP"], "حالة 5")
