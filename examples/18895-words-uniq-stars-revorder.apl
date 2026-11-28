# مثال 18895 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter uniq, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18895-words-uniq-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana level"), [], "حالة 2")
تأكد_يساوي(ف("winter yellow loop planet stone orange"), ["*orange*", "*stone*", "*planet*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("planet over kayak market item forest ocean code"), ["*code*", "*ocean*", "*forest*", "*item*", "*market*", "*over*", "*planet*"], "حالة 4")
تأكد_يساوي(ف("item cloud rocket over over radar"), ["*over*", "*over*", "*rocket*", "*cloud*", "*item*"], "حالة 5")
