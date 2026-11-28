# مثال 48881 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter uniq, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48881-words-uniq-cap-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), ["Brown"], "حالة 2")
تأكد_يساوي(ف("lazy the planet brown level stone"), ["Stone", "Brown", "Planet", "The", "Lazy"], "حالة 3")
تأكد_يساوي(ف("river banana eye window noon loop over"), ["Over"], "حالة 4")
تأكد_يساوي(ف("silver banana lazy bridge banana brown loop dog"), ["Dog", "Brown", "Bridge", "Lazy", "Silver"], "حالة 5")
