# مثال 66362 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter hasa, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/66362-words-hasa-upper-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud rocket jumps"), 0, "حالة 2")
تأكد_يساوي(ف("dog moon night silver"), 0, "حالة 3")
تأكد_يساوي(ف("river eye brown eye over fox apple"), 5, "حالة 4")
تأكد_يساوي(ف("jumps star stone eye purple silver apple yellow summer"), 9, "حالة 5")
