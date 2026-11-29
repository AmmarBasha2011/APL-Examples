
# apl-source:1
# مثال 91386 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـالتكعيب، نفلتر الناتج اللي نصفها زوجي، ونطلع أول عنصر (-1 لو فاضية)
# apl-source:2
# filter mod7, map cube, filter result halfeven, reduce first
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/91386-list2-mod7-cube-halfeven-first.apl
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
      y = x * x * x
      # apl-source:23
      if y // 2 % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  return r[0]
# apl-source:28
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([27]), -1, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([26, 0, -4, -3, 4, 24]), 0, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-5, -3, 14, -7, 6, 24, 11]), 2744, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([1, -9, 15, 15, -4, -1, 29, 9, 26]), 1, "حالة 5")
# apl-source:33
