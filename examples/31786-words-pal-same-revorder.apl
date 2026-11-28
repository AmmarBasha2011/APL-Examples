# مثال 31786 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter pal, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31786-words-pal-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye kayak banana"), ["kayak", "eye"], "حالة 2")
تأكد_يساوي(ف("window noon code bridge"), ["noon"], "حالة 3")
تأكد_يساوي(ف("night tent orange star jumps radar planet"), ["radar"], "حالة 4")
تأكد_يساوي(ف("window data code code pencil eye"), ["eye"], "حالة 5")
