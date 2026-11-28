# مثال 20353 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter pal, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20353-words-pal-revup-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent radar yellow"), ["RADAR"], "حالة 2")
تأكد_يساوي(ف("code apple rocket noon"), ["NOON"], "حالة 3")
تأكد_يساوي(ف("summer moon moon market moon light item"), [], "حالة 4")
تأكد_يساوي(ف("pencil jumps pencil purple winter star market the garden"), [], "حالة 5")
