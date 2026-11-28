# مثال 15006 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter late, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15006-words-late-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana fox loop"), [], "حالة 2")
تأكد_يساوي(ف("eye night silver banana forest lazy"), ["SILVER", "NIGHT"], "حالة 3")
تأكد_يساوي(ف("noon garden purple over pencil"), ["PENCIL", "OVER", "PURPLE", "NOON"], "حالة 4")
تأكد_يساوي(ف("silver winter planet tent level jumps"), ["TENT", "PLANET", "WINTER", "SILVER"], "حالة 5")
