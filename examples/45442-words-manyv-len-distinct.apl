# مثال 45442 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق طول الكلمة كنص، ونطلع عدد المختلف
# words filter manyv, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45442-words-manyv-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market quick item"), 3, "حالة 2")
تأكد_يساوي(ف("list list yellow orange ocean"), 2, "حالة 3")
تأكد_يساوي(ف("noon tent orange brown lazy level"), 3, "حالة 4")
تأكد_يساوي(ف("tree list summer summer brown list fox ocean kayak"), 3, "حالة 5")
