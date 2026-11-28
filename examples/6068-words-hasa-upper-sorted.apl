# مثال 6068 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter hasa, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6068-words-hasa-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon tree pencil"), [], "حالة 2")
تأكد_يساوي(ف("night apple brown tent"), ["APPLE"], "حالة 3")
تأكد_يساوي(ف("night pencil tent tree quick planet radar level"), ["PLANET", "RADAR"], "حالة 4")
تأكد_يساوي(ف("winter tree data night noon eye banana over"), ["BANANA", "DATA"], "حالة 5")
