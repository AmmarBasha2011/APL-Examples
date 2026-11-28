# مثال 11837 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter manyv, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11837-words-manyv-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog purple kayak"), ["k", "p"], "حالة 2")
تأكد_يساوي(ف("level window forest brown light"), ["f", "l", "w"], "حالة 3")
تأكد_يساوي(ف("tent summer yellow ocean window the ocean stone"), ["o", "o", "s", "s", "w", "y"], "حالة 4")
تأكد_يساوي(ف("the market radar light rocket tree"), ["m", "r", "r", "t"], "حالة 5")
