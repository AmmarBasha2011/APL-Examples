# مثال 12100 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة
# words filter short, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12100-words-short-stars-cat.apl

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
    لو طول(w) < 6:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river lazy garden"), "*river**lazy*", "حالة 2")
تأكد_يساوي(ف("cloud summer item bridge"), "*cloud**item*", "حالة 3")
تأكد_يساوي(ف("purple item over jumps silver kayak"), "*item**over**jumps**kayak*", "حالة 4")
تأكد_يساوي(ف("apple radar noon quick yellow star quick level"), "*apple**radar**noon**quick**star**quick**level*", "حالة 5")
