# GrayIndex — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GrayIndex
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GrayIndex — 현재 화면의 회색 색상값 조회](../../docs/PsychOneliners/GrayIndex.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
color = GrayIndex(windowPtrOrScreenNumber,[reflectance])
```

현재 화면 색 깊이(screen depth)의 표준 색상표(CLUT, color lookup table)를 가정할 때, `0`(검은색)에서 `1`(흰색) 사이의 척도로 지정한 회색을 출력하기 위한 CLUT 인덱스를 반환합니다. 예:

```matlab
gray = GrayIndex(w, 0.3);
Screen(w, 'FillRect', gray);
```

`BlackIndex`, `WhiteIndex`를 참고합니다.

화면의 감마(gamma) 함수에 대한 보정은 수행되지 않습니다. 이 함수는 단순한 텍스트나 그래픽용으로 몇 가지 회색을 간편하게 고르기 위한 도구일 뿐입니다. 화면 감마 보정이 필요한 이미지에는 적합하지 않습니다.

화면이 1~8비트 모드일 때 Macintosh OS는 항상 첫 번째 CLUT 원소를 흰색으로, 마지막 원소를 검은색으로 설정합니다. 16비트 또는 32비트 모드에서는 CLUT가 검은색에서 흰색으로 진행합니다. 이러한 CLUT 관례는 Mac OS를 우회해 비디오 드라이버를 직접 호출하는 `Screen` `'SetClut'`으로 덮어쓸 수 있으며, 이를 통해 원하는 어떤 CLUT든 적용할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/GrayIndex.m`
