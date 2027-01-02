# DriftDemo5 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo5
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo5 — 알파 블렌딩과 색 버퍼 마스킹 이중 격자 데모](../../docs/PsychDemos/DriftDemo5.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
function DriftDemo5(angle, cyclespersecond, f, drawmask)
```

새로운 `Screen('DrawTexture')` 명령을 사용하여 애니메이션 격자(animated gratings)를 표시합니다.

이 데모는 원형 조리개(circular apertures)를 통해 보이는 두 개의 이동 사인 격자(drifting sine gratings)를 보여 줍니다. 첫 번째 이동 격자는 서로 다른 방위(orientation)를 가진 두 번째 이동 격자를 표시하는 고리 모양 영역(annulus, ring)으로 둘러싸여 있습니다.

이 데모는 키를 누르거나 20초가 경과하면 종료됩니다.

이 데모는 원형 조리개로 격자를 마스킹하기 위해 Alpha 블렌딩(alpha-blending)과 색상 버퍼 마스킹(color buffer masking)을 사용합니다.

### 매개변수 (Parameters)

- `angle`: 수직 방향에 대한 격자의 각도입니다.
- `cyclespersecond`: 초당 주기(cycles per second) 단위의 격자 속도입니다.
- `f`: 픽셀당 주기(cycles per pixel) 단위의 격자 공간 주파수입니다.
- `drawmask`: `1`로 설정하면 격자 위에 가우시안 조리개(gaussian aperture)를 그립니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo5.m`
