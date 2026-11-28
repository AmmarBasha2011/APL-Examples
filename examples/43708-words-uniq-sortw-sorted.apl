# مثال 43708 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter uniq, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43708-words-uniq-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light"), ["ghilt"], "حالة 2")
تأكد_يساوي(ف("apple brown pencil apple yellow stone"), ["bnorw", "ceilnp", "enost"], "حالة 3")
تأكد_يساوي(ف("eye river star bridge forest over jumps tent"), ["arst", "bdegir", "eforst", "eorv", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("star forest purple banana noon over"), ["arst", "eforst", "eorv"], "حالة 5")
