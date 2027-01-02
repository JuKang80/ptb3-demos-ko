# Eyelink('ReceiveFile') — 트래커에서 EDF 데이터 파일 전송받기

> 📘 원문 번역본: [Eyelink('ReceiveFile') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ReceiveFile.md)

Host PC(트래커 컴퓨터)에 저장된 EDF 데이터 파일을 Display PC(실험용 로컬 컴퓨터)로 가져옵니다.

## 자주 쓰는 예시

```matlab
Eyelink('CloseFile');
status = Eyelink('ReceiveFile', edfFile, 'data', 1);
if status > 0
    fprintf('전송 완료: %d bytes\n', status);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filename` | 트래커에서 가져올 원본 EDF 파일 이름 | 트래커가 마지막으로 연 파일 |
| `dest` | 로컬에 저장할 파일 이름 또는 디렉터리 경로 | 원본과 같은 이름으로 현재 폴더에 저장 |
| `dest_is_path` | `0`이 아니면 `dest`를 디렉터리 경로로 취급해 원본 파일명을 뒤에 붙임 | `0` (`dest`를 파일명으로 취급) |
| `status` *(반환)* | 전송된 파일 크기(바이트, 취소=`0`, 오류=음수, 선택 반환값) | — |

## 주의할 점

- 파일 전송 전에 `Eyelink('SetOfflineMode')`와 `Eyelink('CloseFile')`로 기록과 파일을 먼저 닫아야 합니다.
- 전송 진행 상태 안내까지 한 번에 처리하려면 도우미 함수 `EyelinkTransferFileHelper`를 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ReceiveFile](https://psychtoolbox.org/docs/Eyelink-ReceiveFile) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('OpenFile')](Eyelink-OpenFile.md), [Eyelink('CloseFile')](Eyelink-CloseFile.md), [EyelinkTransferFileHelper](EyelinkTransferFileHelper.md)</sub>
