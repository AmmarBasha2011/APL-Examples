# مثال 5355 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر
# words filter nothe, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5355-words-nothe-len-shortest.apl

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
    لو w != "the":
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "5", "حالة 2")
تأكد_يساوي(ف("star orange loop market"), "4", "حالة 3")
تأكد_يساوي(ف("apple rocket noon market window jumps rocket"), "5", "حالة 4")
تأكد_يساوي(ف("night star star the lazy tree item stone"), "5", "حالة 5")
