
# apl-source:1
# مثال 55335 — قائمة: نفلتر غير الصفرية، نحوّل بـالتكعيب، نفلتر الناتج اللي مربعها أكبر من 5، ونطلع موضع أكبر قيمة (-1 لو فاضية)
# apl-source:2
# filter nonzero, map cube, filter result sqgt, reduce argmax
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/55335-list2-nonzero-cube-sqgt-argmax.apl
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
    if x != 0:
      # apl-source:22
      y = x * x * x
      # apl-source:23
      if y * y > 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  best = 0
  # apl-source:28
  for i in range(len(r)):
    # apl-source:29
    if r[i] > r[best]:
      # apl-source:30
      best = i
  # apl-source:31
  return best
# apl-source:32
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:33
تأكد_يساوي(ف([6]), 0, "حالة 2")
# apl-source:34
تأكد_يساوي(ف([15, 28, 19, -5, -5]), 1, "حالة 3")
# apl-source:35
تأكد_يساوي(ف([26, 10, -6, 25, 22, -3]), 0, "حالة 4")
# apl-source:36
تأكد_يساوي(ف([16, -4, 20, -5, -4, 11, 18, 21, 28]), 8, "حالة 5")
# apl-source:37
