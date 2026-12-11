
# apl-source:1
# مثال 2085 — ديكوريتور بياخد وسيط
# apl-source:2
# A decorator that takes an argument
# apl-source:3
# Demonstrates: ديكوريتور بوسيط، طبقتين، تكرار
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2085-decorator-with-argument.apl
# apl-source:6

# apl-source:7
# لو الديكوريتور محتاج وسيط، بيبقى دالة بترجع ديكوريتور.
# apl-source:8
# يعني تلات طبقات: الوسيط، الديكوريتور، الغلاف.
# apl-source:9

# apl-source:10
def كرر(مرات):
    # apl-source:11
    def ديكوريتور(دالة_):
        # apl-source:12
        def غلاف(*وسائط, **خيارات):
            # apl-source:13
            نتيجة = None
            # apl-source:14
            for _ in range(مرات):
                # apl-source:15
                نتيجة = دالة_(*وسائط, **خيارات)
            # apl-source:16
            return نتيجة
        # apl-source:17
        return غلاف
    # apl-source:18
    return ديكوريتور
# apl-source:19

# apl-source:20
@كرر(3)
# apl-source:21
def اطبع_سطر():
    # apl-source:22
    print("سطر")
# apl-source:23

# apl-source:24
اطبع_سطر()
# apl-source:25

# apl-source:26
# وسيط تاني: تسجيل النداء
# apl-source:27
def مسجّل(وسم):
    # apl-source:28
    def ديكوريتور(دالة_):
        # apl-source:29
        def غلاف(*وسائط, **خيارات):
            # apl-source:30
            print("[" + وسم + "]")
            # apl-source:31
            return دالة_(*وسائط, **خيارات)
        # apl-source:32
        return غلاف
    # apl-source:33
    return ديكوريتور
# apl-source:34

# apl-source:35
@مسجّل("حساب")
# apl-source:36
def جمع(أ, ب):
    # apl-source:37
    return أ + ب
# apl-source:38

# apl-source:39
print(جمع(2, 3))
# apl-source:40
