# مثال 41599 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter uniq, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41599-words-uniq-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree purple ocean"), ["naeco"], "حالة 2")
تأكد_يساوي(ف("lazy garden code planet"), ["tenalp", "edoc", "nedrag", "yzal"], "حالة 3")
تأكد_يساوي(ف("item radar dog planet window silver lazy"), ["yzal", "revlis", "tenalp", "god", "meti"], "حالة 4")
تأكد_يساوي(ف("yellow stone purple river level loop"), ["enots"], "حالة 5")
