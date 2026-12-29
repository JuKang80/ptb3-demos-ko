# PsychPortAudio('GetDeviceSettings') — 관련 문서에만 언급된 하위 명령

`GetDevices`, `Open`, `OpenSlave`, `Stop`, `GetAudioData`, `LatencyBias` 등 여러 `PsychPortAudio` 문서의 `See also`에 기재되어 있는 하위 명령 이름입니다. 공식 `PsychPortAudio` 메인 하위 명령 목록과 단독 문서 페이지에는 별도로 등재되어 있지 않습니다.

## 자주 쓰는 예시

```matlab
% 실제 오디오 장치 정보 조회와 지원 하위 명령 확인
devices = PsychPortAudio('GetDevices');
subfunctions = PsychPortAudio('DescribeModuleFunctionsHelper');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(단독 문서 없음)* | 공식 단독 페이지가 제공되지 않아 호출 구문·인자·반환값이 문서화되어 있지 않음 | — |

## 주의할 점

- 오디오 장치의 속성이나 열린 장치 상태를 조회하려면 `PsychPortAudio('GetDevices')`와 `PsychPortAudio('GetStatus')`를 사용합니다.
- 사용 중인 Psychtoolbox 빌드에서 해당 명령이 실제로 지원되는지 확인하려면 `PsychPortAudio('DescribeModuleFunctionsHelper')`로 하위 명령 목록을 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-GetDevices](https://psychtoolbox.org/docs/PsychPortAudio-GetDevices) (GetDeviceSettings 단독 페이지 없음) · 확인: 2026-12-25 · 관련: [GetDevices](PsychPortAudio-GetDevices.md), [Open](PsychPortAudio-Open.md), [GetAudioData](PsychPortAudio-GetAudioData.md), [PsychPortAudio](PsychPortAudio.md)</sub>
