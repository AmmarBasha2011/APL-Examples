# مثال 31173 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة
# words filter hasa, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31173-words-hasa-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code eye the"), "", "حالة 2")
تأكد_يساوي(ف("quick lazy banana night tent forest"), "lb", "حالة 3")
تأكد_يساوي(ف("dog river silver banana item"), "b", "حالة 4")
تأكد_يساوي(ف("cloud jumps winter lazy moon market quick kayak"), "lmk", "حالة 5")
