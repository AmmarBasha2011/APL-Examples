# مثال 14671 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter vend, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14671-words-vend-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon ocean"), [], "حالة 2")
تأكد_يساوي(ف("dog list tree pencil cloud"), ["EERT"], "حالة 3")
تأكد_يساوي(ف("forest ocean over item the"), ["EHT"], "حالة 4")
تأكد_يساوي(ف("purple level fox orange garden ocean the eye star"), ["EYE", "EHT", "EGNARO", "ELPRUP"], "حالة 5")
