# PsychPortAudio('Volume') — 오디오 출력 볼륨 설정·조회

> 📘 원문 번역본: [PsychPortAudio('Volume') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Volume.md)

오디오 장치 `pahandle`의 전역 볼륨(`masterVolume`)과 슬레이브 장치의 채널별 볼륨(`channelVolumes`)을 설정하고 이전 볼륨 값을 반환합니다.

## 자주 쓰는 예시

```matlab
oldVol = PsychPortAudio('Volume', pahandle, 0.5);                             % 전역 출력 볼륨을 50%로 설정
[oldMaster, oldCh] = PsychPortAudio('Volume', slaveHandle, 1.0, [0.9; 0.25]); % 슬레이브 채널별 볼륨 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 볼륨을 설정·조회할 오디오 장치 핸들 | 필수 |
| `masterVolume` | 장치 전체 출력 샘플에 곱할 전역 배율 (`1.0`: 원본, `0.5`: 절반, `-1`: 위상 반전) | 현재 값만 조회 (초기 `1.0`) |
| `channelVolumes` | 슬레이브 장치 전용 채널별 볼륨 벡터 (예: 2채널 `[0.9; 0.25]`) | 현재 값만 조회 (초기 `1.0`) |

## 주의할 점

- 장치가 열린 상태에서만 적용됩니다. `1.0`보다 큰 값으로 증폭해 최종 샘플이 `-1.0`~`+1.0`을 벗어나면 클리핑 아티팩트나 청력·스피커 손상이 생길 수 있으며, 저지연·고정밀 모드에서는 성능을 위해 출력 샘플을 클램프하지 않습니다.
- 오디오 모니터링 모드에서는 일반·마스터 장치의 모든 볼륨 설정과 슬레이브의 `masterVolume`이 조용히 무시됩니다. 모니터링 볼륨을 조절하려면 마스터에 모니터링 슬레이브를 붙이고 `channelVolumes`를 설정해야 합니다.
- 이 설정은 OS나 오디오 하드웨어 자체의 볼륨·게인·필터에는 관여하지 않습니다. 시간에 따라 볼륨을 동적으로 변조하려면 `OpenSlave`의 AM 변조기 모드를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Volume](https://psychtoolbox.org/docs/PsychPortAudio-Volume) · 확인: 2026-12-22 · 관련: [Open](PsychPortAudio-Open.md), [OpenSlave](PsychPortAudio-OpenSlave.md)</sub>
