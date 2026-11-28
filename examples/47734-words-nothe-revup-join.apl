# مثال 47734 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter nothe, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47734-words-nothe-revup-join.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "KCIUQ", "حالة 2")
تأكد_يساوي(ف("item light star forest over"), "METI THGIL RATS TSEROF REVO", "حالة 3")
تأكد_يساوي(ف("tree star orange lazy kayak purple rocket"), "EERT RATS EGNARO YZAL KAYAK ELPRUP TEKCOR", "حالة 4")
تأكد_يساوي(ف("star bridge night winter yellow garden jumps yellow item"), "RATS EGDIRB THGIN RETNIW WOLLEY NEDRAG SPMUJ WOLLEY METI", "حالة 5")
