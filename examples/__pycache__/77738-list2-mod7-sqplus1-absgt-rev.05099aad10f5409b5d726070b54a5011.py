
# apl-source:1
# مثال 77738 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـمربع زائد واحد، نفلتر الناتج اللي قيمتها المطلقة أكبر من 8، ونطلع القائمة معكوسة
# apl-source:2
# filter mod7, map sqplus1, filter result absgt, reduce rev
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/77738-list2-mod7-sqplus1-absgt-rev.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x % 7 < 3:
      # apl-source:22
      y = x * x + 1
      # apl-source:23
      if abs(y) > 8:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r[::-1]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([27]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 30, 9, 5, -5, -1]), [26, 82, 901], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([7, 6, 30, 13, 4, 19, 6]), [901, 50], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-6, 2, 22, -6, 11, -4]), [37, 485, 37], "حالة 5")
# apl-source:31
