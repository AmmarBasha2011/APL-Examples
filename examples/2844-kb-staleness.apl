# مثال 2844 — قدم مقالات المساعدة
# Stale knowledge base articles
# Demonstrates: محتوى، مواعيد، جودة
#
# Run:  python apl.py examples/2844-kb-staleness.apl

# المقال اللي عدّى عليه سنة من غير مراجعة بيتعلّم للمراجعة.

import datetime

مقالات = [("تركيب الطابعة", datetime.date(2025, 6, 1)), ("إعادة كلمة السر", datetime.date(2026, 10, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل م في مقالات:
    فرق = (اليوم - م[1]).days
    لو فرق > 365:
        اطبع("راجع:", م[0])
    وإلا:
        اطبع("حديث:", م[0])
