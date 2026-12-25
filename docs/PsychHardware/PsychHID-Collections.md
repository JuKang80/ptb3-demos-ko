# PsychHID('Collections') — HID 컬렉션 목록

- 원문: https://psychtoolbox.org/docs/PsychHID-Collections
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부, 호출 구문은 PsychHID 개요 사용법에서 가져옴)

```matlab
collections = PsychHID('Collections', deviceNumber)
```

지정한 USB HID 장치의 모든 컬렉션(collection)을 평평한 목록(flat list)으로 반환해요.

컬렉션은 요소들의 그룹이에요. 컬렉션은 계층 구조라서 컬렉션 안에 다른 컬렉션이 들어갈 수 있어요. 계층을 드러내려면 반환된 구조체의 `memberCollectionIndices` 필드를 쓰는데, 이 필드가 멤버 컬렉션들을 인덱싱해요.

단독 페이지에는 호출 구문이 없어서, 위 구문은 PsychHID 개요 페이지의 사용법 줄에서 가져왔어요.
