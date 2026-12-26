# CIEConeFundamentalsFieldSizeTest — 시야 크기 10도 초과 구간에서 CIE 공식 거동 테스트

- 원문: https://psychtoolbox.org/docs/CIEConeFundamentalsFieldSizeTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. PsychTests 목록 설명은 시야 크기가 표준의 10도 한계를 넘을 때 바탕 공식이 어떻게 거동하는지 테스트한다고 적어요.

CIE 표준에서 시야 크기에 의존하는 양들이 시야 크기에 따라 어떻게 달라지는지 살펴봐요. 특히 표준이 허용하는 바깥 한계인 10도를 넘는 시야 크기를 봐요.

원문 작성자의 결론은 이래요.

1. 황반 색소는 시야 크기가 커질수록 0을 향해 줄어든다고 알려져 있고 CIE 지수 공식도 그런 성질을 가지므로, 10도를 넘는 시야 크기에도 황반 색소 밀도에 대한 CIE 공식을 쓰는 것이 합리적이에요.
2. 색소 광학 밀도에 대한 CIE 공식은 10도를 넘어 확장하면 상수에 점근해요. 망막에서도 그런지는 확실하지 않지만, 시야가 커질수록 이 공식을 쓰는 것이 10도 값을 그대로 쓰는 것보다 나쁠 일은 없어요. 둘이 같기 때문이에요.
3. 큰 시야 크기에 대한 CMF(색대응함수) 추정치는 조심해서 받아들여야 해요. 시야 안에서 변동이 있어 어떤 점 추정치는 어딘가에서는 틀릴 수밖에 없어요. 경계 밖으로 공식을 확장한 CIE 공식은 평균 시야 특성에 대한 좋은 첫 추측이지만, 시야 안 변동과 CIE 추정치 주변의 개인차를 의식하는 것이 중요해요. 예로 무음 대체(silent substitution)로 멜라놉신을 분리하려 할 때 원뿔이 의도치 않게 자극되는 경우를 들어요. CIE 공식은 피험자에게 시야 중심을 최대한 무시하라고 지시하는 큰 시야 색대응을 포착하려는 것이라는 점도 적어요. 역치 실험에서는 지시가 다를 수 있고, 어쨌든 그렇게 하기가 꽤 어려워요. 고리 모양 자극을 쓰면 조금 어긋날 수 있어 고리에서 기본함수를 추정하는 방법을 생각해야 할 수 있어요.

참고 문헌으로 Moreland & Alexander(1997)와 Moreland & Bhatt(1984), Putnam & Bland(2014)를 들어요. Moreland & Alexander는 1도에서 10도 범위의 색대응에서 황반 색소의 효과를 다루고, Moreland & Bhatt는 시야 편심도에 따른 황반 색소 밀도 추정을 다루며, Putnam & Bland는 안구피부 백색증을 가진 피험자 한 명의 황반 색소 광학 밀도 공간 분포를 측정했어요.

관련 항목은 ComputeCIEConeFundamentals와 CIEConeFundamentalsTest예요.

원본 파일은 `Psychtoolbox/PsychTests/CIEConeFundamentalsFieldSizeTest.m`이에요.

[역주] 원문은 "expoential", "resonable", "inadvertant", "obsevers", "Mooreland", "Opth.", "Maxwell?s", "ofmacular"로 적고, Moreland & Bhatt의 연도를 본문에서 1884로, 참고 문헌 목록에서 1984로 다르게 적어요. 표기 차이·오타예요.
