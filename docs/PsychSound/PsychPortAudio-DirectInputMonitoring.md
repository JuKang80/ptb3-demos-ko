# PsychPortAudio('DirectInputMonitoring') — 직접 입력 모니터링 설정

> 📘 원문 번역본: [PsychPortAudio('DirectInputMonitoring') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-DirectInputMonitoring.md)

사운드카드 입력 신호를 중간 처리 없이 출력 단자로 바로 되돌리는 하드웨어 직접 입력 모니터링(direct input monitoring)을 설정합니다. 현재 드라이버 빌드에서는 실제로 동작하지 않으며 하위 호환성 유지를 위해서만 남아 있습니다.

## 자주 쓰는 예시

```matlab
result = PsychPortAudio('DirectInputMonitoring', pahandle, 1, -1, 0, 0.0, 0.5); % 모든 입력 채널을 0번 스테레오 쌍으로 모니터링 시도
result = PsychPortAudio('DirectInputMonitoring', pahandle, 0);                  % 모든 입력 채널 모니터링 끄기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 설정을 변경할 열려 있는 오디오 장치 핸들 | 필수 |
| `enable` | 모니터링 켜기(`1`) 또는 끄기(`0`) | 필수 |
| `inputChannel` | 대상 입력 채널 번호 (`-1`이면 모든 입력 채널 설정 시도) | `-1` |
| `outputChannel` | 모니터링 출력 스테레오 쌍의 기준 채널 번호 (`0`, `2`, `4` 등 짝수) | `0` |
| `gainLevel` | 입력 게인 조정 (음수: 감쇠, 양수: 증폭, `0`: 0 dB 중립 시도) | `0.0` |
| `stereoPan` | 좌우 패닝 위치 (`0.0`: 왼쪽 ~ `0.5`: 가운데 ~ `1.0`: 오른쪽) | `0.5` |

반환값 `result`는 `0`(성공), `1`(잘못된 인자 등 오류), `2`(OS·사운드 시스템·드라이버·하드웨어 미지원), `3`(PortAudio 드라이버 플러그인 미지원)을 뜻합니다.

## 주의할 점

- 현재 드라이버 빌드에서는 실제로 기능하지 않는 하위 호환용 명령이므로 실제 실험의 모니터링 기능으로 의존하면 안 됩니다.
- 장치가 열려 있는 상태에서만 설정이 적용되며, 장치를 닫았다가 다시 열 때 설정이 유지되는지는 하드웨어에 따라 달라 보장되지 않습니다.
- `gainLevel` 단위는 운영체제마다 표준화되어 있지 않고 하드웨어가 무시하거나 근사치만 반영할 수 있으므로 지원 환경이라도 결과를 직접 확인해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-DirectInputMonitoring](https://psychtoolbox.org/docs/PsychPortAudio-DirectInputMonitoring) · 확인: 2026-12-25 · 관련: [PsychPortAudio](PsychPortAudio.md), [Open](PsychPortAudio-Open.md), [GetAudioData](PsychPortAudio-GetAudioData.md)</sub>
