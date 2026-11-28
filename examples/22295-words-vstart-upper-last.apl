# مثال 22295 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter vstart, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22295-words-vstart-upper-last.apl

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
    لو w[0] في "aeiou":
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item garden"), "ITEM", "حالة 2")
تأكد_يساوي(ف("purple loop ocean tree star"), "OCEAN", "حالة 3")
تأكد_يساوي(ف("planet banana light apple data radar jumps level"), "APPLE", "حالة 4")
تأكد_يساوي(ف("summer eye brown kayak level moon yellow"), "EYE", "حالة 5")
