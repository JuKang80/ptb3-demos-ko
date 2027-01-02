# PsychPortAudio('EngineTunables') — 저수준 오디오 드라이버 파라미터 조회·설정

> 📘 원문 번역본: [PsychPortAudio('EngineTunables') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-EngineTunables.md)

`PsychPortAudio`의 저수준 조정 파라미터를 조회하고 선택적으로 변경합니다. 기본값이 대부분의 환경에 최적화되어 있으므로 OS·하드웨어·드라이버 버그를 우회하거나 특수 구성이 필요할 때만 사용합니다.

## 자주 쓰는 예시

```matlab
[yieldSec, mutexOn, lockCore1, autoSuspend, workarounds] = PsychPortAudio('EngineTunables'); % 현재 설정 조회
PsychPortAudio('EngineTunables', [], [], [], 0);                                             % 오디오 서버 자동 일시 중단 끄기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `yieldInterval` | 폴링 실패 시 CPU를 양보하는 간격 (`0.0`~`0.1`초) | 현재 유지 (기본 `0.001`초) |
| `MutexEnable` | 내부 스레드 경합 방지 뮤텍스 잠금 (`1`: 켜기, `0`: 끄기) | 현재 유지 (기본 `1`) |
| `lockToCore1` | Windows 오디오 스레드의 CPU 코어 1 고정 (폐기되어 현재 드라이버에서 조용히 무시) | 현재 유지 |
| `audioserver_autosuspend` | 동작 중 PulseAudio 등 데스크톱 오디오 서버 자동 일시 중단 (`1`: 켜기, `0`: 끄기) | 현재 유지 (기본 `1`) |
| `workarounds` | 버그 우회 비트마스크 (`+1`: `Pa_IsFormatSupported()` 오류 무시, `+2`: 호출 자체 생략) | 현재 유지 |

## 주의할 점

- 파라미터 값을 바꾸려면 드라이버가 유휴 상태여야 합니다(열려 있는 오디오 장치가 없어야 합니다).
- 잘못된 값을 지정하면 심각한 시스템 오작동이 발생할 수 있으므로, 특히 `MutexEnable = 0` 같은 설정은 심각하게 깨진 드라이버를 우회할 때만 Psychtoolbox 포럼·위키 안내를 확인한 뒤 변경합니다.
- `audioserver_autosuspend` 기본값(`1`)은 데스크톱 사운드 서버가 저지연·고정밀 타이밍을 방해하는 것을 막아 주므로 특별한 이유가 없으면 켜 둡니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-EngineTunables](https://psychtoolbox.org/docs/PsychPortAudio-EngineTunables) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [RunMode](PsychPortAudio-RunMode.md)</sub>
