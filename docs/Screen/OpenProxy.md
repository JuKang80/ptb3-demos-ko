# Screen('OpenProxy')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-OpenProxy
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('OpenProxy')` 문서 전체 요약·재구성 (프록시 객체의 개념과 목적, 이미징 파이프라인 훅 체인 동적 전환, 생성·훅 연결·적용·해제 워크플로). 단, `imagingmode` 생략 시 기본값과 유효 플래그 목록 및 부모 창 종료 시 자동 해제 여부는 원문 미기재(`미확인`).

## 개요

`Screen('OpenProxy')`는 연결된 이미지 콘텐츠는 없지만 창이나 **텍스처**의 일반적인 설정을 담을 수 있는 `windowRecord` 컨테이너인 **프록시(proxy) 객체**를 생성합니다.

```matlab
proxyPtr = Screen('OpenProxy', windowPtr [, imagingmode]);
```

## 목적 및 활용 개념

- 프록시는 **텍스처**, 오프스크린 창, **온스크린 창**과 같은 `windowRecord`이지만, 자체 이미지 데이터는 갖지 않습니다.
- **주요 용도**: 이미징 파이프라인(imaging pipeline)에서 사용할 **추가 훅 함수 체인(hook function chains)**을 저장하는 것입니다.
- 원문 그대로 사용자 스크립트는 서로 다른 이미지 처리 하위 작업마다 별도의 프록시 객체를 만들고 각각에 적절한 사용자 정의 훅 체인을 붙인 뒤, 이미지 처리 함수에 다른 프록시 객체를 전달하는 것만으로 훅 체인을 손쉽게 전환할 수 있습니다(`Its useful ...`, `The users script can create special proxy objects ... attach proper user defined hook chains to it`).
  - **[역주]** 원문에 축약형 아포스트로피 누락(`"Its useful"` → `It's useful`), 소유격 아포스트로피 누락(`"The users script"` → `The user's script`), 복수 선행사 `proxy objects`를 단수 대명사 `"to it"`으로 받은 수 불일치가 있습니다.
- 이를 통해 고정된 개수의 이미징 훅에 제한되지 않고 새로운 훅 체인을 동적으로 만들어 사용할 수 있습니다.
- 프록시와 이미징 파이프라인의 상세 내용은 원문 그대로 `help PsychGLImageProcessing`(`more infos`)을 참고하도록 안내합니다.
  - **[역주]** 원문의 `"more infos"`는 불가산 명사 `info`/`information`에 복수형 `-s`를 붙인 비표준 표기입니다.

## 주요 인자 및 생명주기

- **`windowPtr`**: 이미지 처리가 수행될 대상 부모 **온스크린 창**의 핸들입니다.
- **`imagingmode`** *(선택)*: 원문 그대로 이미지 처리의 경계 조건을 정의하는 플래그입니다(`'imagingmode' flags to define the boundary conditions for image processing.`).
  - **[역주]** 원문 마지막 문장에 서술 동사가 빠진 문장 단편으로 기재되어 있습니다.
- **반환값 `proxyPtr`**: 새로 생성된 프록시 객체의 핸들입니다.
- **훅 추가·수정**: `proxyPtr`을 `Screen('Hookfunction', ...)` 하위 명령에 전달해 훅 함수를 추가하거나 수정합니다.
  - **[역주]** 원문은 `Hookfunction`(소문자 `f`)으로 표기하고 있습니다.
- **프록시 적용**: `Screen('TransformTexture')` 함수를 통해 프록시를 적용합니다.
- **프록시 해제**: 일반 **텍스처**나 창과 동일하게 `Screen('Close', proxyPtr)` 또는 `Screen('CloseAll');` 명령으로 삭제할 수 있습니다.

## 원문 미확인 사항

- `imagingmode` 인자 생략 시 기본값 및 전달 가능한 구체적 플래그 상수 목록(`help PsychGLImageProcessing` 참조 필요): `미확인`
- `windowPtr`에 오프스크린 창 핸들을 전달할 수 있는지 여부(원문은 부모 **온스크린 창** 핸들만 명시): `미확인`
- 부모 **온스크린 창**을 `Screen('Close', windowPtr)`로 닫았을 때 연결된 프록시 객체가 함께 자동 해제되는지 여부: `미확인`

## 관련 함수

- `Hookfunction`, `TransformTexture`
