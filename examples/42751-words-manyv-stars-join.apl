# مثال 42751 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter manyv, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42751-words-manyv-stars-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light eye market"), "*eye* *market*", "حالة 2")
تأكد_يساوي(ف("purple tree over item jumps apple"), "*purple* *tree* *over* *item* *apple*", "حالة 3")
تأكد_يساوي(ف("light tent garden level quick"), "*garden* *level* *quick*", "حالة 4")
تأكد_يساوي(ف("dog garden banana stone winter moon bridge"), "*garden* *banana* *stone* *winter* *moon* *bridge*", "حالة 5")
