# مثال 20760 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter nothe, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20760-words-nothe-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple stone"), ["pple", "tone"], "حالة 2")
تأكد_يساوي(ف("purple yellow tree river level summer"), ["ellow", "evel", "iver", "ree", "ummer", "urple"], "حالة 3")
تأكد_يساوي(ف("window tent the data purple planet rocket"), ["ata", "ent", "indow", "lanet", "ocket", "urple"], "حالة 4")
تأكد_يساوي(ف("window noon cloud rocket item loop star"), ["indow", "loud", "ocket", "oon", "oop", "tar", "tem"], "حالة 5")
