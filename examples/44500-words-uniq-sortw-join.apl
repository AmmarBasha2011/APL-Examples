# مثال 44500 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter uniq, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44500-words-uniq-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "alyz", "حالة 2")
تأكد_يساوي(ف("dog item winter star banana river"), "dgo eimt einrtw arst", "حالة 3")
تأكد_يساوي(ف("code silver jumps light kayak banana"), "cdeo eilrsv jmpsu ghilt", "حالة 4")
تأكد_يساوي(ف("over river yellow star pencil list"), "eorv arst ceilnp ilst", "حالة 5")
