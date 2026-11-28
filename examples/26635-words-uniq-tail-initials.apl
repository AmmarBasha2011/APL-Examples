# مثال 26635 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter uniq, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26635-words-uniq-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil brown code"), "ero", "حالة 2")
تأكد_يساوي(ف("noon planet window radar banana"), "l", "حالة 3")
تأكد_يساوي(ف("river yellow light stone orange noon"), "itr", "حالة 4")
تأكد_يساوي(ف("radar stone forest eye list tree apple eye yellow"), "toi", "حالة 5")
