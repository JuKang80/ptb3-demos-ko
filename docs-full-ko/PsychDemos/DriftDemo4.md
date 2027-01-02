# DriftDemo4 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo4
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo4 — GLSL 절차적 텍스처 셰이더 격자 애니메이션 데모](../../docs/PsychDemos/DriftDemo4.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
function DriftDemo4([angle=0][, cyclespersecond=1][, freq=1/360][, gratingsize=360][, internalRotation=0])
```

새로운 `Screen('DrawTexture')` 명령을 사용해 애니메이션 격자(animated grating)를 표시합니다. 이 데모는 절차적 텍스처 매핑(procedural texture mapping)을 통해 이러한 격자를 빠르게 그리는 방법을 시연합니다. GLSL 셰이딩 언어와 버텍스·프래그먼트 셰이더(vertex- and fragmentshaders)를 지원하는 하드웨어에서만 동작합니다. 키보드의 아무 키나 누르면 데모가 종료됩니다.

격자를 텍스처 이미지에 미리 인코딩하지 않고, 대신 작은 알고리즘인 절차적 텍스처 셰이더(procedural texture shader)를 그래픽 프로세서(GPU)에서 실행해 그리기 시점에 격자를 즉석에서 계산합니다.

이 방식은 매우 빠르고 효율적입니다. 격자의 모든 매개변수를 동적으로 변경할 수 있습니다. 가보(Gabor) 자극에 대한 유사한 접근법은 `ProceduralGaborDemo`를 확인하십시오. 한 번에 수많은 가보 패치를 매우 빠르게 그리는 방법은 `ProceduralGarboriumDemo`를 참고하십시오. 해당 데모의 코드와 이 데모의 설정 코드를 조합하면 다수의 사인 격자를 그리도록 손쉽게 수정할 수 있습니다.

### 선택 매개변수 (Optional Parameters)

- `angle`: 도(degree) 단위의 격자 회전 각도입니다. (기본값: `0`)
- `internalRotation`: 사각형 이미지 패치 전체를 회전할지(기본값 `0`), 아니면 사각형 패치 내부의 격자만 회전할지 선택합니다. (기본값: `0`)
- `gratingsize`: 픽셀 단위의 2차원 격자 패치 크기입니다. (기본값: `360`)
- `freq`: 픽셀당 주기 수(cycles per pixel) 단위의 사인 격자 주파수입니다. (기본값: `1/360`)
- `cyclespersecond`: 초당 주기 수(cycles per second) 단위의 이동 속도(drift speed)입니다. (기본값: `1`)

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo4.m`
