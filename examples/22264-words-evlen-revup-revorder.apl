# مثال 22264 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter evlen, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22264-words-evlen-revup-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple eye loop"), ["POOL"], "حالة 2")
تأكد_يساوي(ف("light kayak ocean noon level garden"), ["NEDRAG", "NOON"], "حالة 3")
تأكد_يساوي(ف("apple light brown window noon the night"), ["NOON", "WODNIW"], "حالة 4")
تأكد_يساوي(ف("brown orange level over loop light banana"), ["ANANAB", "POOL", "REVO", "EGNARO"], "حالة 5")
