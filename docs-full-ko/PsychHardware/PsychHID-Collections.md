# PsychHID('Collections') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-Collections
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('Collections') — HID 컬렉션 목록 조회](../../docs/PsychHardware/PsychHID-Collections.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

지정한 USB HID 장치에 있는 모든 컬렉션(collection)의 평면 목록(flat list)을 반환합니다. 컬렉션은 요소(element)들의 묶음입니다.

컬렉션은 계층 구조(hierarchical)를 가지며, 하나의 컬렉션이 다른 컬렉션을 포함할 수 있습니다. 계층 구조를 파악하려면 반환된 구조체의 `memberCollectionIndices` 필드(하위 멤버 컬렉션의 인덱스를 담고 있음)를 사용합니다.

### 참고 항목
