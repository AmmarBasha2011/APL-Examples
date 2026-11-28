# مثال 18422 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter hasa, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18422-words-hasa-tail-initials.apl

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
    لو "a" في w:
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy star"), "at", "حالة 2")
تأكد_يساوي(ف("market banana forest data radar banana"), "aaaaa", "حالة 3")
تأكد_يساوي(ف("tent apple yellow silver bridge pencil"), "p", "حالة 4")
تأكد_يساوي(ف("data pencil tent level kayak the lazy jumps light"), "aaa", "حالة 5")
