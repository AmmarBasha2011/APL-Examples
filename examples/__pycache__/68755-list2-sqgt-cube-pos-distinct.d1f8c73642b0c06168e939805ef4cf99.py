
# apl-source:1
# مثال 68755 — قائمة: نفلتر اللي مربعها أكبر من 7، نحوّل بـالتكعيب، نفلتر الناتج الموجبة، ونطلع عدد القيم المختلفة
# apl-source:2
# filter sqgt, map cube, filter result pos, reduce distinct
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/68755-list2-sqgt-cube-pos-distinct.apl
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
    if x * x > 7:
      # apl-source:22
      y = x * x * x
      # apl-source:23
      if y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(set(r))
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-1, -6]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([28, 17, -9, -5]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([29, 28, 14, 7]), 4, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([2, 13, -1, 2, -3, 15, 8, 25, 21]), 5, "حالة 5")
# apl-source:31
