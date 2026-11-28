# مثال 43429 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter uniq, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43429-words-uniq-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item purple loop"), "ITEM", "حالة 2")
تأكد_يساوي(ف("loop bridge river purple star pencil"), "PENCIL", "حالة 3")
تأكد_يساوي(ف("apple kayak data radar night apple banana"), "NIGHT", "حالة 4")
تأكد_يساوي(ف("eye item kayak star ocean data stone yellow fox"), "FOX", "حالة 5")
