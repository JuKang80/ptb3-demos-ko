# FitConeFundamentalsTest — CIE 원뿔 기본값 맞추기 탐색 테스트

- 원문: https://psychtoolbox.org/docs/FitConeFundamentalsTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. lambdaMax(최대 흡수 파장)를 바꿔 가며 여러 광색소 노모그램(nomogram)으로 얻은 흡광도로 CIE 원뿔 기본값(cone fundamentals)을 얼마나 잘 맞출 수 있는지 탐색하는 프로그램이에요.

원문의 DHB 메모 결론은, CIE 기본값 맥락에서는 StockmanSharpe 노모그램과 그 공칭 lambdaMax 값을 쓰는 게 현재로선 가장 좋다는 거예요. 2도 CIE 기본값에 대한 맞춤이 완벽하지는 않지만 꽤 좋고, 공칭 노모그램 맞춤에서 생기는 편차는 기본값 자체에 대한 확실성에 비하면 아마 작을 거라고 해요(직관에 근거한 판단이라고 원문이 밝히고, 예로 Stockman-Sharpe와 Smith-Pokorny 기본값 사이의 차이보다 작다고 해요).

[역주] 원문에 probaby(probably), develope(develop) 오타가 있어요.

더 나은 노모그램을 만들 수도 있는데, 예를 들어 ser/ala 다형성을 맞춤에 명시적으로 넣는 방법이 있지만, 로그 파장 축을 따라 광색소 흡광도 모양이 일정하다는 편리한 가정을 유지하고 싶다면 이득이 있을지 확실하지 않다고 해요. 기본값을 부품에서 맞추는 쪽으로 정말 가려면 lambdaMax 값뿐 아니라 여러 밀도(density)도 함께 탐색하는 게 아마 맞는 길이라고 해요.

원문 이력에는 8/11/11에 dhb가 작성했고, 8/14/11에 정리·주석 추가, 8/10/13에 메모 추가, 12/4/20에 mk가 Octave 지원을 추가했다고 적혀 있어요.

원본 파일은 `Psychtoolbox/PsychTests/FitConeFundamentalsTest.m`이에요.
