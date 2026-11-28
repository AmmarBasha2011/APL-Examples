# مثال 13243 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أول عنصر
# words filter nothe, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13243-words-nothe-len-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light the moon"), "5", "حالة 2")
تأكد_يساوي(ف("noon winter over forest stone quick"), "4", "حالة 3")
تأكد_يساوي(ف("radar silver orange night data"), "5", "حالة 4")
تأكد_يساوي(ف("radar orange data banana tent market light apple jumps"), "5", "حالة 5")
