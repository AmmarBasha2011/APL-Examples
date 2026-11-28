# مثال 28674 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter uniq, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28674-words-uniq-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "STAR", "حالة 2")
تأكد_يساوي(ف("over fox river eye winter kayak"), "OVER FOX WINTER", "حالة 3")
تأكد_يساوي(ف("orange item light quick data fox ocean"), "ORANGE ITEM LIGHT QUICK FOX OCEAN", "حالة 4")
تأكد_يساوي(ف("forest jumps rocket fox lazy window rocket kayak over"), "FOREST JUMPS ROCKET FOX LAZY ROCKET OVER", "حالة 5")
