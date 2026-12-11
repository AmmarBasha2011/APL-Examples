
# apl-source:1
# مثال 2087 — كائن كمفتاح قاموس
# apl-source:2
# An object as a dictionary key
# apl-source:3
# Demonstrates: __hash__، __eq__، مفاتيح مخصصة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2087-object-dict-key.apl
# apl-source:6

# apl-source:7
# الكائن بيبقى مفتاح صالح لو عنده __hash__ و __eq__ متوافقين.
# apl-source:8
# القاموس بيعتبرهم نفس المفتاح لو الاتنين متساويين ونفس الهاش.
# apl-source:9

# apl-source:10
class مدينة:
    # apl-source:11
    def __init__(ذات, اسم, دولة):
        # apl-source:12
        ذات.اسم = اسم
        # apl-source:13
        ذات.دولة = دولة
# apl-source:14

    # apl-source:15
    def __eq__(ذات, تاني):
        # apl-source:16
        if not isinstance(تاني, مدينة):
            # apl-source:17
            return NotImplemented
        # apl-source:18
        return (ذات.اسم, ذات.دولة) == (تاني.اسم, تاني.دولة)
# apl-source:19

    # apl-source:20
    def __hash__(ذات):
        # apl-source:21
        return hash((ذات.اسم, ذات.دولة))
# apl-source:22

    # apl-source:23
    def __repr__(ذات):
        # apl-source:24
        return ذات.اسم + "/" + ذات.دولة
# apl-source:25

# apl-source:26
سكان = {
    # apl-source:27
    مدينة("القاهرة", "مصر"): 10,
    # apl-source:28
    مدينة("دبي", "الإمارات"): 3,
# apl-source:29
}
# apl-source:30

# apl-source:31
# كائن جديد بنفس البيانات بيلاقي نفس المدخل
# apl-source:32
print(سكان[مدينة("القاهرة", "مصر")])
# apl-source:33

# apl-source:34
سكان[مدينة("الرياض", "السعودية")] = 7
# apl-source:35
print(len(سكان))
# apl-source:36

# apl-source:37
# المجموعة بتشيل التكرار بنفس الطريقة
# apl-source:38
print(len(set([مدينة("دبي", "الإمارات"), مدينة("دبي", "الإمارات")])))
# apl-source:39
