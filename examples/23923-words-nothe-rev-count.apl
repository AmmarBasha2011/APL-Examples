# مثال 23923 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع العدد
# words filter nothe, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23923-words-nothe-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light river"), 2, "حالة 2")
تأكد_يساوي(ف("market lazy the planet tent"), 4, "حالة 3")
تأكد_يساوي(ف("planet star window summer river loop ocean over"), 8, "حالة 4")
تأكد_يساوي(ف("star stone summer item ocean apple tree"), 7, "حالة 5")
