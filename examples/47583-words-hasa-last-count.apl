# مثال 47583 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع العدد
# words filter hasa, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47583-words-hasa-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud"), 0, "حالة 2")
تأكد_يساوي(ف("data market forest banana window"), 3, "حالة 3")
تأكد_يساوي(ف("summer silver fox purple list the"), 0, "حالة 4")
تأكد_يساوي(ف("summer cloud code list brown yellow quick light apple"), 1, "حالة 5")
