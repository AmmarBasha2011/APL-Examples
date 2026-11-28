# مثال 20690 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter vend, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20690-words-vend-sortw-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree list"), ["eert"], "حالة 2")
تأكد_يساوي(ف("summer data tent apple list tree"), ["eert", "aelpp", "aadt"], "حالة 3")
تأكد_يساوي(ف("dog list the quick lazy over"), ["eht"], "حالة 4")
تأكد_يساوي(ف("jumps jumps cloud summer radar quick silver"), [], "حالة 5")
