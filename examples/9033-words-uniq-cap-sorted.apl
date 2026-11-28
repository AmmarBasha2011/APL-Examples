# مثال 9033 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter uniq, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9033-words-uniq-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden ocean"), ["Garden", "Ocean"], "حالة 2")
تأكد_يساوي(ف("bridge window brown purple dog"), ["Bridge", "Brown", "Dog"], "حالة 3")
تأكد_يساوي(ف("over light planet ocean level summer"), ["Light", "Ocean", "Over", "Planet"], "حالة 4")
تأكد_يساوي(ف("banana forest noon level tree item banana jumps"), ["Forest", "Item", "Jumps"], "حالة 5")
