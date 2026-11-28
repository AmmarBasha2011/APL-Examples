# مثال 10570 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع العدد
# words filter nothe, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10570-words-nothe-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 1, "حالة 2")
تأكد_يساوي(ف("cloud kayak fox market"), 4, "حالة 3")
تأكد_يساوي(ف("moon radar noon lazy apple dog radar"), 7, "حالة 4")
تأكد_يساوي(ف("ocean code silver level ocean bridge fox eye"), 8, "حالة 5")
