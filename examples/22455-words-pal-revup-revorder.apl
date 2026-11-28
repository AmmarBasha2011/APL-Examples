# مثال 22455 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter pal, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22455-words-pal-revup-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light code"), [], "حالة 2")
تأكد_يساوي(ف("tent yellow data noon rocket garden"), ["NOON"], "حالة 3")
تأكد_يساوي(ف("level jumps silver cloud dog market kayak"), ["KAYAK", "LEVEL"], "حالة 4")
تأكد_يساوي(ف("silver over forest the moon rocket lazy"), [], "حالة 5")
