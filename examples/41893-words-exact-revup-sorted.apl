# مثال 41893 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter exact, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41893-words-exact-revup-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), ["KAYAK"], "حالة 2")
تأكد_يساوي(ف("brown over fox brown orange"), ["NWORB", "NWORB"], "حالة 3")
تأكد_يساوي(ف("winter rocket item tree moon quick apple garden"), ["ELPPA", "KCIUQ"], "حالة 4")
تأكد_يساوي(ف("tent orange planet summer winter brown"), ["NWORB"], "حالة 5")
