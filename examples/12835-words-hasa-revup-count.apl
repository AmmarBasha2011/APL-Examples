# مثال 12835 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع العدد
# words filter hasa, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12835-words-hasa-revup-count.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown banana"), 1, "حالة 2")
تأكد_يساوي(ف("garden noon list tent ocean rocket"), 2, "حالة 3")
تأكد_يساوي(ف("ocean bridge over orange lazy eye"), 3, "حالة 4")
تأكد_يساوي(ف("river pencil the pencil stone brown tent"), 0, "حالة 5")
