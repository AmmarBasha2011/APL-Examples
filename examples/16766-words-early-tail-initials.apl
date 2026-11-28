# مثال 16766 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter early, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16766-words-early-tail-initials.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver garden list"), "ai", "حالة 2")
تأكد_يساوي(ف("item banana garden lazy night"), "taaa", "حالة 3")
تأكد_يساوي(ف("tree over cloud cloud fox brown"), "llor", "حالة 4")
تأكد_يساوي(ف("yellow garden stone data cloud tree pencil"), "aal", "حالة 5")
