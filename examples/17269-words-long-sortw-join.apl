# مثال 17269 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter long, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17269-words-long-sortw-join.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple"), "elppru", "حالة 2")
تأكد_يساوي(ف("market dog level river dog kayak"), "aekmrt eellv eirrv aakky", "حالة 3")
تأكد_يساوي(ف("planet rocket dog rocket star quick"), "aelnpt cekort cekort cikqu", "حالة 4")
تأكد_يساوي(ف("tent jumps night ocean eye orange kayak"), "jmpsu ghint aceno aegnor aakky", "حالة 5")
