# مثال 6027 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter pal, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6027-words-pal-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple orange yellow"), [], "حالة 2")
تأكد_يساوي(ف("dog tree banana yellow list"), [], "حالة 3")
تأكد_يساوي(ف("lazy bridge level code noon kayak"), ["KAYAK", "NOON", "LEVEL"], "حالة 4")
تأكد_يساوي(ف("lazy brown kayak quick jumps orange"), ["KAYAK"], "حالة 5")
