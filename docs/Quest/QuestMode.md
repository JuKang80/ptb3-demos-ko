# QuestMode

- **원문 URL**: https://psychtoolbox.org/docs/QuestMode
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 사후 PDF 최빈값 역치 추정치 `t`와 해당 위치의 비정규화 PDF 값 `p` 반환, `See`, 공식 소스 경로). 단, `q`가 벡터일 때의 동작 및 동률 최빈값(tie) 처리 방식은 원문 미기재(`미확인`).

## 개요

`QuestMode`는 QUEST 사후 확률밀도함수(posterior PDF)의 최빈값(mode) 역치 추정치와 그 지점의 비정규화 PDF 값을 반환하는 함수입니다. (공식 경로: `Psychtoolbox/Quest/QuestMode.m`)

```matlab
[t, p] = QuestMode(q)
```

- 공식 `Quest` 색인 페이지(`https://psychtoolbox.org/docs/Quest`)에서는 Watson & Pelli(1983)의 원안 절차에서 권장된 추정 방식으로 소개합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 설명 |
|---|---|---|---|
| 입력 | `q` | 필수 | QUEST 구조체 |
| 출력 | `t` | - | 사후 PDF의 최빈값(mode) 역치 추정치 |
| 출력 | `p` | - | `t` 지점에서의 비정규화(unnormalized) PDF 값 |

## 원문 미확인 사항

- `q`가 구조체 벡터일 때의 반환 형태, 최대값이 여러 지점에 걸쳐 동률일 때의 선택 규칙 및 보간 여부: `미확인`

## 관련 함수

- `Quest`, `QuestMean`, `QuestQuantile`, `QuestPdf`
