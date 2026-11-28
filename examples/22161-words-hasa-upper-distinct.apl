# مثال 22161 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter hasa, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22161-words-hasa-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog quick"), 0, "حالة 2")
تأكد_يساوي(ف("river night fox cloud"), 0, "حالة 3")
تأكد_يساوي(ف("planet kayak winter the quick"), 2, "حالة 4")
تأكد_يساوي(ف("market river planet purple loop radar jumps the cloud"), 3, "حالة 5")
