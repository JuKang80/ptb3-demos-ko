# Eyelink('OpenFile') — 트래커 컴퓨터에 EDF 데이터 파일 열기

> 📘 원문 번역본: [Eyelink('OpenFile') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-OpenFile.md)

Host PC(트래커 컴퓨터)에 새 EDF 데이터 파일을 열고, 이전에 열려 있던 파일은 닫습니다.

## 자주 쓰는 예시

```matlab
edfFile = 'sub01.edf';
status = Eyelink('OpenFile', edfFile);
if status ~= 0
    error('EDF 파일을 열 수 없습니다: %s', edfFile);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filename` | 트래커 PC에 생성할 EDF 파일 이름 | 필수 |
| `dontOpenExisting` | 하위 호환용 레거시 플래그(`0`만 허용, 0이 아니면 오류 중단) | `0` |
| `status` *(반환)* | 열기 결과(`0`=성공, 그 외=오류 코드, 선택 반환값) | — |

## 주의할 점

- 같은 이름의 EDF 파일이 트래커 PC에 이미 있으면 경고 없이 덮어씁니다.
- `dontOpenExisting`을 `0`이 아닌 값으로 넘기면 데이터 손실 방지를 위해 즉시 오류로 중단하므로 사용하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-OpenFile](https://psychtoolbox.org/docs/Eyelink-OpenFile) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('CloseFile')](Eyelink-CloseFile.md), [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md)</sub>
