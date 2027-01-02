# CLUTMappingBugTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CLUTMappingBugTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CLUTMappingBugTest — 소프트웨어 CLUT 매핑 회귀 테스트](../../docs/PsychTests/CLUTMappingBugTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
CLUTMappingBugTest([CLUTMapLength=[256, 2048]])
```

`CLUTMapLength` = 테스트할 `CLUT`의 길이입니다. 적절한 값은 `256`, ..., `2048`입니다. 최신 GPU에서는 최대 `8192`까지 작동하며, 2017년 기준 최신 세대 하드웨어에서는 최대 `16384`까지 작동할 수 있습니다. 생략하면 `CLUTMapLength` `256`과 `2048`로 테스트를 실행합니다.

이 테스트는 Denis Pelli가 작성한 `CLUTMappingBug.m`에서 파생되었으며, 2017년 5월 PTB 릴리스에서 발생한 다음 버그를 시연한 것입니다(현재는 수정되었으며 이 테스트가 이를 검증합니다):

이 프로그램은 2017년 5월 Psychtoolbox 릴리스에서 나타난 소프트웨어 `CLUT` 매핑의 버그를 시연합니다. 부동소수점 색상(`FillRect`의 인자)을 소프트웨어 `CLUT` 내 인덱스 선택으로 변환하는 반올림 규칙이 바뀐 것으로 보입니다. 제 프로그램들은 소프트웨어 `CLUT`를 사용하며, 이전에는 자극을 안정적으로 표시했습니다. 새 릴리스 이후에는 부동소수점 색상이 잘못된 `CLUT` 항목으로 매핑되는 것처럼 자극이 왜곡됩니다.

MacBook Pro (Retina, 15-inch, Mid 2015). MATLAB 8.6.0.267246 (R2015b), Psychtoolbox 3.0.14 beta.

이 프로그램은 회색 램프(gray ramp)로 `CLUT`를 로드한 뒤 두 개의 `CLUT` 항목(`rectEntry`와 `screenEntry`)을 녹색으로 설정합니다. 그런 다음 `FillRect`를 사용해 전체 화면을 `screenEntry` 색상으로 채우고, 작은 사각형을 `rectEntry` 색상으로 채웁니다. 모든 것이 정상 작동한다면 두 색상 값 모두 동일한 녹색을 표시해야 합니다. 이 테스트는 `CLUT` 길이가 짧고(예: `256`) 항목 번호가 작을 때(100 미만)는 잘 작동합니다. `CLUT` 길이가 크거나 항목 번호가 크면 실패합니다. `CLUT` 크기가 `2048`일 때는 항목 `1`에서도 실패합니다. 올바른 `CLUT` 항목에서 정확히 1만큼 어긋나는 것일 가능성이 매우 높지만, 여기서는 단 두 개의 `CLUT` 항목만 녹색이기 때문에 실패가 매우 뚜렷하게 드러납니다. 1만큼 어긋나는 오류(off by one)는 제 정신물리학 프로그램에서도 치명적입니다.

`CLUTMapLength=256`과 `rectEntry=20`으로 설정하면 모든 것이 정상 작동하며 예상대로 화면 전체에 같은 녹색이 표시됩니다. 그런 다음 `rectEntry=128`로 설정하면 사각형이 녹색이 아니라 회색이 됩니다. `CLUTMapLength`를 `2048`로 늘리면 사각형과 화면 배경이 모두 검은색이 되어 녹색이 전혀 나오지 않습니다.

이는 `FillRect`의 부동소수점 색상 인자를 `CLUT` 인덱스로 변환할 때 사용하는 반올림 규칙의 문제로 보입니다.

제 MacBook Pro에서 실행할 때 `EnableNative10BitFramebuffer`를 켜면 이 버그가 사라진다는 사실이 매우 의외였습니다. 제 정신물리학 소프트웨어에서는 항상 그 옵션을 켜 두고 있음에도 여전히 반올림 버그를 겪고 있습니다. 이 데모와 제 정신물리학 소프트웨어 사이에 무엇이 다른지 확실하지 않습니다. 그 소프트웨어에서 겪고 있던 문제를 분리하기 위해 이 프로그램을 작성했습니다.

`denis.pelli@nyu.edu`

2017년 5월 30일

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/CLUTMappingBugTest.m`
