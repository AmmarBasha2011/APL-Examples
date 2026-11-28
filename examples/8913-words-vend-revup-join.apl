# مثال 8913 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter vend, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8913-words-vend-revup-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge yellow"), "EGDIRB", "حالة 2")
تأكد_يساوي(ف("night tree forest forest bridge summer"), "EERT EGDIRB", "حالة 3")
تأكد_يساوي(ف("over moon apple bridge tree brown apple"), "ELPPA EGDIRB EERT ELPPA", "حالة 4")
تأكد_يساوي(ف("item moon lazy jumps garden yellow loop bridge"), "EGDIRB", "حالة 5")
