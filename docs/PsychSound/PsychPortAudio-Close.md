# PsychPortAudio('Close') — 오디오 장치 닫기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-Close
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성 (원문 자체가 짧아요)

```matlab
PsychPortAudio('Close' [, pahandle]);
```

PortAudio 오디오 장치를 닫아요. 선택 인자 `pahandle`은 닫을 장치의 핸들이에요. 생략하면 모든 오디오 장치가 닫히고 드라이버가 종료돼요.

## 실무 메모
- 실험 종료·오류 처리 경로에서는 핸들을 지정해 닫는 쪽이 다른 장치에 영향을 주지 않아요. 전체 종료가 목적일 때만 인자 없이 호출하세요. (원문 외 운용 조언이에요.)
