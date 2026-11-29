
# apl-source:1
# مثال 95014 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 2، نحوّل بـتقييد من تحت عند 2، نفلتر الناتج اللي مش من مضاعفات 3، ونطلع المجموع
# apl-source:2
# filter absgt, map floork, filter result not3, reduce sum
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95014-list2-absgt-floork-not3-sum.apl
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
    if abs(x) > 2:
      # apl-source:22
      y = max(x, 2)
      # apl-source:23
      if y % 3 != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([17, -2, 17]), 34, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-8, 29, -8, 19, 23, 30, -4]), 77, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([30, 20, 26, 9, 1, -4]), 48, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([19, -1, 17, -4, 25, 21, 20]), 83, "حالة 5")
# apl-source:31
