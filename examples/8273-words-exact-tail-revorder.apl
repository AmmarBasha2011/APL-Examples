# مثال 8273 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter exact, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8273-words-exact-tail-revorder.apl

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
    لو طول(w) == 4:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree loop radar"), ["oop", "ree"], "حالة 2")
تأكد_يساوي(ف("code data lazy star over level"), ["ver", "tar", "azy", "ata", "ode"], "حالة 3")
تأكد_يساوي(ف("bridge data purple list dog stone eye"), ["ist", "ata"], "حالة 4")
تأكد_يساوي(ف("silver data quick rocket stone orange summer"), ["ata"], "حالة 5")
