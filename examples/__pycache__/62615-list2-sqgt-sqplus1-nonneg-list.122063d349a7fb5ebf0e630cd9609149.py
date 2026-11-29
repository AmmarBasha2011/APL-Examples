
# apl-source:1
# مثال 62615 — قائمة: نفلتر اللي مربعها أكبر من 2، نحوّل بـمربع زائد واحد، نفلتر الناتج غير السالبة، ونطلع القائمة نفسها
# apl-source:2
# filter sqgt, map sqplus1, filter result nonneg, reduce list
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/62615-list2-sqgt-sqplus1-nonneg-list.apl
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
    if x * x > 2:
      # apl-source:22
      y = x * x + 1
      # apl-source:23
      if y >= 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([28, -3, 14]), [785, 10, 197], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([27, 3, 14, -1, 20, -7, 27]), [730, 10, 197, 401, 50, 730], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([17, 19, 27, 13, 25, 4, 15, 24]), [290, 362, 730, 170, 626, 17, 226, 577], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([14, 23, -8, 2, 7, 26, 19, -1]), [197, 530, 65, 5, 50, 677, 362], "حالة 5")
# apl-source:31
