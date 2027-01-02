# Datapixx('WritePropixxTScopePages') — T-Scope 이미지 페이지 쓰기

> 📘 원문 번역본: [Datapixx('WritePropixxTScopePages') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-WritePropixxTScopePages.md)

PROPixx T-Scope 모드에서 고속 재생할 이진 이미지 1장 이상을 PROPixx 내부 RAM에 내려받습니다.

## 자주 쓰는 예시

```matlab
pageData = zeros(1, 259200, 'uint8');   % 1920x1080비트(259,200바이트) 1페이지
Datapixx('WritePropixxTScopePages', 1, pageData);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pageIndex` | 쓰기를 시작할 PROPixx RAM 페이지 인덱스(`1`~`8064`) | 필수 |
| `pageData` | `uint8`(unsigned char) 이미지 데이터 배열(`259,200`바이트의 정수 배, 크기로 페이지 수 결정) | 필수 |

## 주의할 점

- T-Scope 이미지 1장은 `1920 × 1080`비트(`259,200`바이트)이며 리틀 엔디언(little-endian)으로 저장되어 0번 바이트의 0번 비트가 왼쪽 위 픽셀을 제어합니다.
- PROPixx의 2GB RAM 중 예약 32MB를 제외한 2016MB를 256kB 경계로 정렬해 최대 `8064`페이지를 저장할 수 있습니다.
- 예시는 `Propixx10kHzTScopeDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-WritePropixxTScopePages](https://psychtoolbox.org/docs/Datapixx-WritePropixxTScopePages) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('EnablePropixxTScopePrepRequest')](Datapixx-EnablePropixxTScopePrepRequest.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md)</sub>
