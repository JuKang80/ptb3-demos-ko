# Datapixx('RegWrRd') — 레지스터 캐시 즉시 쓰고 스냅샷 다시 읽기

> 📘 원문 번역본: [Datapixx('RegWrRd') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWrRd.md)

로컬 레지스터 캐시의 변경을 USB로 Datapixx에 즉시 쓴 뒤, 장치 레지스터의 최신 스냅샷을 로컬 캐시로 다시 읽어오는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMarker');                % 로컬 캐시에 마커 기록 명령 설정
Datapixx('RegWrRd');                  % 장치에 적용 후 최신 레지스터 읽어오기
markerTime = Datapixx('GetMarker');   % 갱신된 캐시에서 마커 시각 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'RegWrRd'`만 전달 | — |

## 주의할 점

- 모든 `Set*` 함수는 로컬 캐시에 쓰고 모든 `Get*` 함수는 로컬 캐시에서 읽으므로, 설정 반영과 최신 상태 조회를 동시에 할 때 표준적으로 `RegWrRd`를 호출합니다.
- 상태 읽기가 필요 없는 단순 쓰기는 `RegWr`를, 비디오·픽셀 동기화에 맞추려면 `RegWrRdVideoSync`·`RegWrRdPixelSync`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWrRd](https://psychtoolbox.org/docs/Datapixx-RegWrRd) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWr')](Datapixx-RegWr.md), [Datapixx('RegWrRdVideoSync')](Datapixx-RegWrRdVideoSync.md), [Datapixx('RegWrRdPixelSync')](Datapixx-RegWrRdPixelSync.md)</sub>
