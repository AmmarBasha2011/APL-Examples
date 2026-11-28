# مثال 11956 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال
# words filter nothe, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11956-words-nothe-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple"), 4, "حالة 2")
تأكد_يساوي(ف("moon moon apple light tent"), 17, "حالة 3")
تأكد_يساوي(ف("summer planet lazy eye tent light ocean banana"), 31, "حالة 4")
تأكد_يساوي(ف("banana pencil list level star summer"), 25, "حالة 5")
