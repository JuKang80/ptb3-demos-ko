# PsychPortAudio('CreateBuffer') — 동적 오디오 재생 버퍼 만들기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-CreateBuffer
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
bufferhandle = PsychPortAudio('CreateBuffer' [, pahandle], bufferdata);
```

PortAudio 오디오 장치용 동적 오디오 데이터 재생 버퍼를 새로 만들고 초기 데이터로 채워요. 새 버퍼의 `bufferhandle`을 반환하고, `pahandle`은 채울 버퍼가 속한 장치의 선택적 핸들이에요.

`bufferdata`는 `double()` 또는 `single()` 형식 오디오 데이터 행렬이에요. 각 행이 사운드 채널 하나, 각 열이 채널별 샘플 하나를 나타내며 부동소수점 값만 지원해요. 샘플은 -1.0에서 +1.0 범위여야 하고 0.0은 무음이에요. 가장 낮은 지연과 최상의 타이밍을 위해, 샘플레이트 변환·형식 변환·범위 검사/클리핑에 드는 계산 시간과 지연을 드라이버가 아낄 수 있도록 최적 형식과 샘플레이트 그대로 데이터를 주도록 의도적으로 제한한 인터페이스예요.

버퍼는 `PsychPortAudio('RefillBuffer')`로 언제든 다시 채울 수 있고, 더 이상 쓰지 않으면 `PsychPortAudio('DeleteBuffer')`로 지울 수 있어요. 실제 재생은 `PsychPortAudio('AddToSchedule')`로 오디오 재생 스케줄에 버퍼를 붙여서 해요. 같은 버퍼를 여러 오디오 장치에서 동시에, 또는 하나 이상의 재생 스케줄 안에서 여러 번 붙여 쓸 수 있어요.

## 같이 보기
Open, FillBuffer, GetStatus
