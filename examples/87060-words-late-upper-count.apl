# مثال 87060 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع العدد
# words filter late, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/87060-words-late-upper-count.apl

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
    لو w[0] >= "m":
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud"), 0, "حالة 2")
تأكد_يساوي(ف("tent over tent radar moon"), 5, "حالة 3")
تأكد_يساوي(ف("winter item orange moon lazy quick night light"), 5, "حالة 4")
تأكد_يساوي(ف("lazy fox code fox orange pencil forest silver bridge"), 3, "حالة 5")
