# Eyelink('CloseFile') — 트래커 EDF 데이터 파일 닫기

> 📘 원문 번역본: [Eyelink('CloseFile') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-CloseFile.md)

EyeLink 트래커 PC 하드디스크에 열려 있는 EDF(EyeLink Data File) 기록 파일을 닫습니다.

## 자주 쓰는 예시

```matlab
Eyelink('StopRecording');
status = Eyelink('CloseFile');   % 0이면 정상 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 파일 닫기 결과(`0`=성공, 그 외=오류 코드, 선택 반환값) | — |

## 주의할 점

- `Eyelink('ReceiveFile')`로 EDF 파일을 실험 PC로 전송하기 전에 반드시 `CloseFile`로 트래커의 파일을 먼저 닫아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-CloseFile](https://psychtoolbox.org/docs/Eyelink-CloseFile) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('OpenFile')](Eyelink-OpenFile.md), [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md)</sub>
