# مثال 16368 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع العدد
# words filter nothe, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16368-words-nothe-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden kayak"), 2, "حالة 2")
تأكد_يساوي(ف("noon data fox rocket silver data"), 6, "حالة 3")
تأكد_يساوي(ف("forest the stone light planet apple level orange"), 7, "حالة 4")
تأكد_يساوي(ف("jumps tree cloud star code code eye stone dog"), 9, "حالة 5")
