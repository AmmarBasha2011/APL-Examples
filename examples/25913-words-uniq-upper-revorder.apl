# مثال 25913 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter uniq, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25913-words-uniq-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud radar"), ["CLOUD"], "حالة 2")
تأكد_يساوي(ف("star apple stone level summer stone"), ["STONE", "STONE", "STAR"], "حالة 3")
تأكد_يساوي(ف("dog jumps radar code fox moon market"), ["MARKET", "FOX", "CODE", "JUMPS", "DOG"], "حالة 4")
تأكد_يساوي(ف("light purple moon pencil stone fox tree"), ["FOX", "STONE", "PENCIL", "LIGHT"], "حالة 5")
