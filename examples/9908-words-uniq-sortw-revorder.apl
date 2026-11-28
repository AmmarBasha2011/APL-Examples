# مثال 9908 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter uniq, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9908-words-uniq-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("ocean apple apple banana"), ["aceno"], "حالة 3")
تأكد_يساوي(ف("tree window jumps garden purple river"), ["adegnr", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("star rocket market banana level river the silver kayak"), ["eilrsv", "eht", "aekmrt", "cekort", "arst"], "حالة 5")
