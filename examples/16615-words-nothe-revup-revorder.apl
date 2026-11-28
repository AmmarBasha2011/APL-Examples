# مثال 16615 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter nothe, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16615-words-nothe-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market tent level"), ["LEVEL", "TNET", "TEKRAM"], "حالة 2")
تأكد_يساوي(ف("quick yellow item pencil"), ["LICNEP", "METI", "WOLLEY", "KCIUQ"], "حالة 3")
تأكد_يساوي(ف("planet code forest silver silver window"), ["WODNIW", "REVLIS", "REVLIS", "TSEROF", "EDOC", "TENALP"], "حالة 4")
تأكد_يساوي(ف("kayak rocket pencil level apple noon garden"), ["NEDRAG", "NOON", "ELPPA", "LEVEL", "LICNEP", "TEKCOR", "KAYAK"], "حالة 5")
