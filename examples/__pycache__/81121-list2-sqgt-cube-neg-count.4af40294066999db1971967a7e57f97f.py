
# apl-source:1
# مثال 81121 — قائمة: نفلتر اللي مربعها أكبر من 3، نحوّل بـالتكعيب، نفلتر الناتج السالبة، ونطلع العدد
# apl-source:2
# filter sqgt, map cube, filter result neg, reduce count
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/81121-list2-sqgt-cube-neg-count.apl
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
    if x * x > 3:
      # apl-source:22
      y = x * x * x
      # apl-source:23
      if y < 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-7, -1]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([12, 2, 14, 11, -6]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([2, 23, 18, 22, 16, 17]), 0, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-4, 5, -7, -6, 30, 9, 13, 21]), 3, "حالة 5")
# apl-source:31
