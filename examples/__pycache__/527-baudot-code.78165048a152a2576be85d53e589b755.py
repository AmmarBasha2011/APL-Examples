
# apl-source:1
# مثال 527 — شفرة بودو
# apl-source:2
# Baudot ITA2
# apl-source:3
# Demonstrates: خمسة بتات، سجل حروف وأرقام
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/527-baudot-code.apl
# apl-source:6

# apl-source:7
# Assertion style:
# apl-source:8
#   دالة تأكد_يساوي(فعلي, متوقع, اسم):
# apl-source:9
#     لو فعلي != متوقع:
# apl-source:10
#       اطبع "فشل:", اسم
# apl-source:11
#       اطبع "  متوقع:", متوقع
# apl-source:12
#       اطبع "  فعلي:", فعلي
# apl-source:13
#       قياسي_نظام_اخرج(1)
# apl-source:14
#     اطبع "ناجح:", اسم
# apl-source:15

# apl-source:16
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:17
  if فعلي != متوقع:
    # apl-source:18
    print("فشل:", اسم)
    # apl-source:19
    print("  متوقع:", متوقع)
    # apl-source:20
    print("  فعلي:", فعلي)
    # apl-source:21
    قياسي_نظام_اخرج(1)
  # apl-source:22
  print("ناجح:", اسم)
# apl-source:23

# apl-source:24
# الجرس في الجدول هو \x07 (\a حرف عادي في APL عشان مسارات ويندوز).
# apl-source:25
# شفرة بودو-موراي ITA2 للتليكس: خمسة بتات مع سجل حروف وأرقام
# apl-source:26
# Demonstrates: جدولان بسجلين, رموز تحول 27 و31, ترميز ثنائي قديم
# apl-source:27

# apl-source:28
حروف = "#E\nA SIU\rDRJNFCKTZLWHYPQOBG*MXV="
# apl-source:29
أرقام = "#3\n- \x07\r$4',!:(5\")2#6019?+*/.="
# apl-source:30
تحول_أرقام = 27
# apl-source:31
تحول_حروف = 31
# apl-source:32

# apl-source:33
def موقع_في(ح, جدول):
  # apl-source:34
  for ي in range(len(جدول)):
    # apl-source:35
    if جدول[ي] == ح:
      # apl-source:36
      return ي
  # apl-source:37
  return -1
# apl-source:38

# apl-source:39
def رقمية(ح):
  # apl-source:40
  return (موقع_في(ح, حروف) == -1) == False
# apl-source:41

# apl-source:42
def شفر_بودو(نص):
  # apl-source:43
  رموز = []
  # apl-source:44
  سجل = 0
  # apl-source:45
  for ح in نص:
    # apl-source:46
    if رقمية(ح) == False:
      # apl-source:47
      if سجل != 2:
        # apl-source:48
        رموز.append(تحول_أرقام)
        # apl-source:49
        سجل = 2
      # apl-source:50
      رموز.append(موقع_في(ح, أرقام))
    # apl-source:51
    else:
      # apl-source:52
      if سجل != 1:
        # apl-source:53
        رموز.append(تحول_حروف)
        # apl-source:54
        سجل = 1
      # apl-source:55
      رموز.append(موقع_في(ح, حروف))
  # apl-source:56
  return رموز
# apl-source:57

# apl-source:58
تأكد_يساوي(موقع_في("H", حروف), 20, "موقع H")
# apl-source:59
تأكد_يساوي(شفر_بودو("HELLO"), [31, 20, 1, 18, 18, 24], "كلمة حروف")
# apl-source:60
تأكد_يساوي(شفر_بودو("A1"), [31, 3, 27, 21], "حرف ثم رقم")
# apl-source:61
تأكد_يساوي(شفر_بودو("AB"), [31, 3, 25], "لا تحول زائد")
# apl-source:62
