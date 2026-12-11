
# apl-source:1
# مثال 2022 — صنف بيتعد ويتفهرس
# apl-source:2
# A class that can be counted and indexed
# apl-source:3
#
# apl-source:4
# Run:  python apl.py examples/2022-class-dunder-sequence.apl
# apl-source:5

# apl-source:6
# الأصناف بتتكلم مع اللغة من خلال دوال خاصة: __len__ للطول،
# apl-source:7
# __getitem__ للفهرسة، __iter__ للحلقة، __contains__ لكلمة في.
# apl-source:8
# لما تعرّفهم، الكائن بيتصرف زي التسلسلات الجاهزة.
# apl-source:9

# apl-source:10
class حقيبة:
    # apl-source:11
    def __init__(ذات, عناصر):
        # apl-source:12
        ذات.عناصر = list(عناصر)
# apl-source:13

    # apl-source:14
    def __len__(ذات):
        # apl-source:15
        return len(ذات.عناصر)
# apl-source:16

    # apl-source:17
    def __getitem__(ذات, موضع):
        # apl-source:18
        return ذات.عناصر[موضع]
# apl-source:19

    # apl-source:20
    def __iter__(ذات):
        # apl-source:21
        return iter(ذات.عناصر)
# apl-source:22

    # apl-source:23
    def __contains__(ذات, شيء):
        # apl-source:24
        return شيء in ذات.عناصر
# apl-source:25

    # apl-source:26
    def __repr__(ذات):
        # apl-source:27
        return "حقيبة(" + str(ذات.عناصر) + ")"
# apl-source:28

# apl-source:29
ح = حقيبة(["كتاب", "قلم", "مسطرة"])
# apl-source:30
print(ح)
# apl-source:31
print(len(ح))
# apl-source:32
print(ح[1])
# apl-source:33
print("قلم" in ح, "شنطة" in ح)
# apl-source:34

# apl-source:35
# الحلقة والتقطيع والفهرسة السالبة كلهم شغالين
# apl-source:36
for ع in ح:
    # apl-source:37
    print("-", ع)
# apl-source:38
print(ح[-1])
# apl-source:39

# apl-source:40
# التحويل لقائمة
# apl-source:41
print(list(ح), sorted(ح))
# apl-source:42
