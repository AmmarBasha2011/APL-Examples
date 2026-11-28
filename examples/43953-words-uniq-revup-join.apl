# مثال 43953 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter uniq, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43953-words-uniq-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange market"), "EGNARO TEKRAM", "حالة 2")
تأكد_يساوي(ف("eye eye lazy market quick"), "YZAL TEKRAM KCIUQ", "حالة 3")
تأكد_يساوي(ف("dog item dog loop eye market night"), "GOD METI GOD TEKRAM THGIN", "حالة 4")
تأكد_يساوي(ف("stone stone jumps garden star jumps"), "ENOTS ENOTS SPMUJ NEDRAG RATS SPMUJ", "حالة 5")
