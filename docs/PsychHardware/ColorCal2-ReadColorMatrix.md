# ColorCal2('ReadColorMatrix') — 색 보정 행렬 읽기

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
cMatrix = ColorCal2('ReadColorMatrix');
```

`ReadColourMatrix`라고 써도 돼요. 장치에서 색 보정 행렬 3개를 모두 가져와 9x3 행렬로 반환해요. 3행씩이 보정 행렬 하나를 나타내고, 모든 값은 부동소수점 형식이에요. 모든 운영체제에서 쓸 수 있는 공통 명령이에요.
