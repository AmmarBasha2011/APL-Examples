# مثال 28784 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter manyv, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28784-words-manyv-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), ["Pencil"], "حالة 2")
تأكد_يساوي(ف("banana market apple yellow night garden"), ["Garden", "Yellow", "Apple", "Market", "Banana"], "حالة 3")
تأكد_يساوي(ف("cloud market item moon tent level over"), ["Over", "Level", "Moon", "Item", "Market", "Cloud"], "حالة 4")
تأكد_يساوي(ف("moon star river jumps over rocket radar light window"), ["Window", "Radar", "Rocket", "Over", "River", "Moon"], "حالة 5")
