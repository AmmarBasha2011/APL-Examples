# مثال 12847 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter vend, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12847-words-vend-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud bridge stone"), "STONE", "حالة 2")
تأكد_يساوي(ف("yellow code market list"), "CODE", "حالة 3")
تأكد_يساوي(ف("market yellow quick stone bridge orange"), "ORANGE", "حالة 4")
تأكد_يساوي(ف("jumps planet ocean garden tree ocean tent"), "TREE", "حالة 5")
