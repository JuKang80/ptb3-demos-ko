# PsychPortAudio('DeleteBuffer') — 동적 오디오 버퍼 삭제

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-DeleteBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
result = PsychPortAudio('DeleteBuffer'[, bufferhandle] [, waitmode]);
```

기존 동적 오디오 데이터 재생 버퍼를 삭제해요.

- `bufferhandle`은 삭제할 버퍼 핸들이에요. 생략하면 모든 버퍼가 삭제돼요.
- `waitmode`는 삭제하려는 버퍼가 현재 사용 중일 때, 즉 활성 오디오 장치의 오디오 재생 스케줄 일부일 때 어떻게 할지를 정해요. 기본값 0이면 버퍼를 삭제하지 않고 그냥 반환해요. 1로 두면 버퍼를 안전하게 삭제할 수 있을 때까지 기다려요.

## 같이 보기
Open, FillBuffer, GetStatus
