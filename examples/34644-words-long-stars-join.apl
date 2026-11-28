# مثال 34644 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter long, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34644-words-long-stars-join.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone summer"), "*stone* *summer*", "حالة 2")
تأكد_يساوي(ف("yellow silver brown pencil river"), "*yellow* *silver* *brown* *pencil* *river*", "حالة 3")
تأكد_يساوي(ف("noon silver radar window code"), "*noon* *silver* *radar* *window* *code*", "حالة 4")
تأكد_يساوي(ف("yellow star orange data planet jumps"), "*yellow* *star* *orange* *data* *planet* *jumps*", "حالة 5")
