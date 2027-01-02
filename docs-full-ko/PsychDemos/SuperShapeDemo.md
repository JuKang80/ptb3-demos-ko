# SuperShapeDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SuperShapeDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SuperShapeDemo — OpenGL 3D 슈퍼셰이프 데모](../../docs/PsychDemos/SuperShapeDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

OpenGL로 SuperShapes 그리기

이 데모는 Gielis가 발견한 공식(*A generic geometric transformation that unifies a wide range of natural and abstract shapes*, American Journal of Botany 90(3):333–338, 2003)을 사용하여 3D 슈퍼셰이프(supershape)를 계산하고 표시합니다.

관련 항목: https://en.wikipedia.org/wiki/Superformula

"매개변수 `m`은 도형의 대칭 개수와 관련되며, 매개변수 `n1`은 모서리의 평탄함·날카로움과 변의 볼록성을 결정합니다. 두 매개변수 `n2`와 `n3`는 도형이 단위원에 내접하는지 외접하는지를 나타냅니다." (출처: https://know-center.tugraz.at/download_extern/papers/ISGI_SuperShapes_Lex_Kienreich.pdf)

방향키(cursor keys)로 도형을 회전할 수 있습니다.

데모 화면에 표시된 키를 누르고 새 숫자 매개변수를 입력하여 도형 매개변수를 변경할 수 있습니다.

`ESCape` 키를 누르면 데모를 종료합니다.

이 데모를 실행할 때는 잠시 기다려 주십시오. 슈퍼셰이프와 그 법선 벡터(normal vectors) 및 메시(mesh)를 계산하는 과정은 연산량이 많아 시간이 걸립니다. 이를 크게 가속하는 유일한 방법은 대부분의 계산을 GPU의 GLSL 버텍스 셰이더(vertex shader)와 지오메트리 셰이더(geometry shader) 내부에서 수행하는 것입니다. 이 고급 과제는 현재 독자의 몫으로 남겨 두었습니다.

이 데모는 Joana Leitao가 작성하여 기여했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SuperShapeDemo.m`
