# مثال 16542 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter uniq, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16542-words-uniq-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox silver"), "*fox* *silver*", "حالة 2")
تأكد_يساوي(ف("ocean jumps the summer"), "*ocean* *jumps* *the*", "حالة 3")
تأكد_يساوي(ف("the quick tent quick cloud tent yellow"), "*the* *quick* *quick* *cloud*", "حالة 4")
تأكد_يساوي(ف("list river radar the the purple night"), "*list* *the* *the* *night*", "حالة 5")
