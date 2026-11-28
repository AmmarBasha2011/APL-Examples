# مثال 7404 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع العدد
# words filter nothe, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7404-words-nothe-revup-count.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone"), 1, "حالة 2")
تأكد_يساوي(ف("list night tree brown"), 4, "حالة 3")
تأكد_يساوي(ف("silver the bridge light eye ocean lazy"), 6, "حالة 4")
تأكد_يساوي(ف("tree orange banana quick jumps lazy forest"), 7, "حالة 5")
