# ColorCal2('MeasureXYZ') — 현재 빛의 삼자극값 측정

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
s = ColorCal2('MeasureXYZ');
```

현재 빛의 삼자극값을 측정해요. x, y, z를 부동소수점 형식으로 담은 구조체를 반환해요. 이 값은 장치에 보통 저장돼 있는 첫 번째 보정 행렬을 곱해 보정해야 해요. 원문 예시는 `ReadColorMatrix`로 행렬을 읽은 뒤 `cMatrix(1:3,:) * [s.x s.y s.z]'`로 보정해요. 모든 운영체제에서 쓸 수 있는 공통 명령이에요.
