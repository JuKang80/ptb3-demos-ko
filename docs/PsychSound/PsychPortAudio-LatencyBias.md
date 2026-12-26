# PsychPortAudio('LatencyBias') — 오디오 지연 바이어스 설정·조회

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-LatencyBias
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
oldbias = PsychPortAudio('LatencyBias', pahandle [,biasSecs]);
```

장치 `pahandle`의 오디오 출력 지연 바이어스를 초 단위 `biasSecs`로 설정하고/하거나 이전 바이어스를 반환해요. 설정이 적용되려면 장치가 열려 있어야 하고, 장치를 다시 열 때마다 0으로 초기화돼요.

PsychPortAudio는 타이밍을 맞추려고 오디오 출력 장치의 예상 지연 값을 계산해요. 어떤 이유로 그 지연 값이 조금 어긋나면 이 함수로 바이어스 값을 줘 계산값을 보정할 수 있어요.

이 `biasSecs` 설정은 장치가 재생 또는 캡처 중 하나만 하는 심플렉스 모드면 재생이나 캡처에 적용돼요. 동시 캡처·재생용 풀듀플렉스 모드로 열었으면 바이어스 값은 재생 타이밍과 타임스탬프에만 적용되고 캡처 타이밍·타임스탬프에는 적용되지 않아요.

지연에 대한 더 자세한 설명은 PsychPortAudio 온라인 도움말을 보세요.

## 같이 보기
Open, GetDeviceSettings
