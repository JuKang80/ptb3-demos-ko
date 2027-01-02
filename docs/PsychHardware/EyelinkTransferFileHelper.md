# EyelinkTransferFileHelper — EDF 파일 전송 및 상태 안내 도우미

> 📘 원문 번역본: [EyelinkTransferFileHelper — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkTransferFileHelper.md)

Host PC의 EDF 데이터 파일 복사본을 Display PC의 실험 폴더로 전송하고 진행 피드백을 출력하는 도우미 함수입니다.

## 자주 쓰는 예시

```matlab
Eyelink('CloseFile');
EyelinkTransferFileHelper(el, edfFile);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | `EyelinkInitDefaults`로 생성한 EyeLink 구조체 | 필수 |
| `edfFile` | 트래커에서 가져올 EDF 파일 이름 문자열 | 필수 |

## 주의할 점

- 파일 전송 전에 `Eyelink('SetOfflineMode')`와 `Eyelink('CloseFile')`을 먼저 호출해야 합니다.
- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkOneLiners/EyelinkTransferFileHelper.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkTransferFileHelper](https://psychtoolbox.org/docs/EyelinkTransferFileHelper) · 확인: 2026-12-24 · 관련: [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md), [Eyelink('CloseFile')](Eyelink-CloseFile.md), [EyelinkOneLiners](EyelinkOneLiners.md)</sub>
