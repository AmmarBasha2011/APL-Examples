# مثال 31797 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter vstart, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31797-words-vstart-sortw-join.apl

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
    لو w[0] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "aceno", "حالة 2")
تأكد_يساوي(ف("silver ocean tree eye radar market"), "aceno eey", "حالة 3")
تأكد_يساوي(ف("silver jumps item banana river pencil garden"), "eimt", "حالة 4")
تأكد_يساوي(ف("pencil tree summer market list bridge"), "", "حالة 5")
