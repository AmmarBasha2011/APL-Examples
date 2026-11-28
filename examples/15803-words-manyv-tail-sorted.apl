# مثال 15803 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter manyv, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15803-words-manyv-tail-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy"), [], "حالة 2")
تأكد_يساوي(ف("garden ocean night forest banana"), ["anana", "arden", "cean", "orest"], "حالة 3")
تأكد_يساوي(ف("dog quick rocket dog apple banana quick quick"), ["anana", "ocket", "pple", "uick", "uick", "uick"], "حالة 4")
تأكد_يساوي(ف("orange jumps cloud market dog orange pencil brown noon"), ["arket", "encil", "loud", "oon", "range", "range"], "حالة 5")
