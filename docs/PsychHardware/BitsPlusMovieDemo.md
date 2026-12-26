# BitsPlusMovieDemo — Bits++ 룩업 테이블 애니메이션 데모

- 원문: https://psychtoolbox.org/docs/BitsPlusMovieDemo
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (원문 전체 요지)

BitsPlusMovieDemo는 Bits++ 박스를 이용해 룩업 테이블 애니메이션으로 역위상(counterphase) 깜빡이는 격자를 표시해요.

blit가 빠르게 일어나도록 clut들을 미리 계산해 오프스크린 메모리에 써 둬야 해요. 이 예제에서는 각 clut가 자기 오프스크린 창에 들어가요. 실제 응용에서는 큰 오프스크린 창 하나를 할당하고 각 clut를 그 안의 다른 rect에 넣으면 사전 계산이 상당히 빠르다는 것을 발견했다고 해요.
