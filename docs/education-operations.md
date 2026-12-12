---
hide:
  - navigation
---

# 사내 교육 준비 실습

신청자를 확인하고, 오전반 명단을 강사에게 보낸 뒤, 과제 파일을 모으는 과정을 따라가 봅니다. 처음 세 가지는 하나의 Excel 파일로 연습할 수 있습니다. 실제 이름이나 연락처는 필요 없습니다.

<span id="_2"></span>**Excel을 열기 전에** 연습할 프로그램부터 설치하세요. [명단 비교](tools/excel-list-compare/index.md#download), [보이는 칸 붙여넣기](tools/visible-cells-paste/index.md#download), [선택범위 내보내기](tools/excel-selection-export/index.md#download)는 설치할 때 Excel을 닫아야 합니다.

아래 표를 복사해 빈 Excel 시트의 **A1**에 붙여 넣으세요. A열부터 E열까지 다섯 열에 나뉘어 들어갑니다. 시트 이름을 **신청자**로 바꾸고 파일을 `교육연습.xlsx`로 저장하세요.

<div id="practice-list" markdown>

| 신청자 | 반 | 상태 | 내부 메모 | 출석부 |
| --- | --- | --- | --- | --- |
| A01 | 오전 | 대기 | 연락 | A01 |
| A02 | 오후 | 대기 | 확인 | A02 |
| A03 | 오전 | 대기 | 회신 | A03 |
| A04 | 오후 | 대기 | 확인 | A04 |
| A05 | 오전 | 대기 | 회신 | A05 |
| A06 | 오후 | 대기 | 확인 | A03 |

<div class="copy-row">
<button type="button" class="md-button md-button--primary" id="copy-list" hidden>연습 명단 복사</button>
<span role="status" id="copy-status"></span>
</div>
</div>

출석부는 별도로 받은 명단입니다. 같은 행에 있는 신청자와 출석자가 서로 다를 수 있습니다.

## <span id="_3"></span><span id="_4"></span><span id="_5"></span>1. 여섯 명이 모두 왔을까? {#compare}

[Excel 명단 비교 설치하기](tools/excel-list-compare/index.md#download)

1. 신청 번호가 적힌 **A2:A7**을 선택합니다. 마우스 오른쪽 버튼을 눌러 **명단 비교 → 첫 번째 목록 담기**를 고릅니다.
2. 출석부의 **E2:E7**을 선택하고 **명단 비교 → 두 번째 목록 담아 비교**를 고릅니다.
3. 새로 열린 **명단비교_결과** 시트를 읽어 보세요. 이 예에서는 두 번호가 나옵니다.

| 번호 | 신청자 | 출석부 | 무엇을 확인할까요? |
| --- | ---: | ---: | --- |
| A03 | 1번 | 2번 | 출석부에 같은 번호가 두 번 적혔습니다. |
| A06 | 1번 | 0번 | 출석부에 번호가 없습니다. |

A06이 결석했을 수도 있고, 출석부 마지막 줄에 번호를 잘못 적었을 수도 있습니다. [원래 명단에서 해당 번호를 찾아](tools/excel-list-compare/index.md#results) 확인한 뒤 바로잡으세요.

## <span id="_6"></span><span id="_7"></span><span id="_8"></span>2. 오전반만 ‘확정’으로 바꾸기 {#paste}

[보이는 칸 붙여넣기 설치하기](tools/visible-cells-paste/index.md#download)

1. 원래 파일로 돌아와 **A1:D7**을 선택합니다. **데이터 → 필터**를 누르고 B열에서 **오전**만 남기세요. 위에서부터 A01, A03, A05가 보입니다.
2. 새 시트의 A1, A2, A3에 각각 `확정`을 적습니다. 세 칸을 함께 선택하고 **Ctrl+C**를 누릅니다.
3. 명단 시트로 돌아와 **C2 한 칸**만 선택합니다. 마우스 오른쪽 버튼을 눌러 **보이는 칸에 붙여넣기**를 고릅니다.
4. B열 필터에서 모든 반을 다시 표시합니다. **C2·C4·C6은 확정**, C3·C5·C7은 대기여야 합니다. 맞으면 파일을 저장하세요.

이 도구는 순서대로 값을 넣습니다. 접수번호를 찾아 주지 않으므로 사람마다 점수가 다르면 복사하기 전에 양쪽 순서부터 맞추세요. [되돌릴 수 있는 경우](tools/visible-cells-paste/index.md#undo)도 확인할 수 있습니다.

## <span id="_9"></span><span id="_10"></span><span id="_11"></span>3. 강사에게 보낼 명단 만들기 {#export}

[선택범위 내보내기 설치하기](tools/excel-selection-export/index.md#download)

1. B열 필터에서 다시 **오전**만 남깁니다. D열 머리글에서 마우스 오른쪽 버튼을 눌러 **숨기기**를 선택합니다.
2. 이름 상자에 `A1:D7`을 입력하고 **Enter**를 누릅니다. 이름 상자는 수식 입력줄 왼쪽에 셀 주소가 표시되는 칸입니다.
3. 선택한 셀에서 마우스 오른쪽 버튼을 누르고 **선택범위 내보내기 → 새 Excel로**를 선택합니다.

새 파일은 제목까지 **4행 3열**입니다. 숨긴 D열과 선택하지 않은 E열은 모두 빠집니다.

| 신청자 | 반 | 상태 |
| --- | --- | --- |
| A01 | 오전 | 확정 |
| A03 | 오전 | 확정 |
| A05 | 오전 | 확정 |

내용을 확인한 뒤 **Ctrl+S**를 눌러 `오전반_강사용.xlsx`로 저장하세요. [새 파일에 포함되는 값과 서식](tools/excel-selection-export/index.md#supported-range)도 살펴보세요.

## <span id="_12"></span><span id="_13"></span><span id="_14"></span>4. 한 사람당 한 파일씩 모으기 {#collect}

[파일 목록을 Excel로 만들기 설치 안내](tools/file-list-to-excel/index.md#install)

연습용 폴더에 `A01_과제.txt`, `A03_과제.txt`, `A03_과제_수정.txt`를 넣어 보세요. 파일이 세 개여도 오전반 세 명이 모두 제출한 것은 아닙니다.

1. 폴더를 마우스 오른쪽 버튼으로 누르고 **더 많은 옵션 표시 → 하위 폴더까지 Excel로**를 고릅니다.
2. **Files** 시트에서 이름과 수정일을 봅니다. A03의 파일 두 개 중 어떤 것을 쓸지 확인하고, A05의 파일이 다른 곳에 있는지도 확인합니다.
3. 복사 기능을 설치했다면 **Ctrl**을 누른 채 A01의 파일 이름과 A03의 수정본 이름을 차례로 선택합니다. 선택한 칸에서 마우스 오른쪽 버튼을 눌러 **파일목록 → 선택한 파일 복사…**를 고릅니다.
4. 창에 나온 파일이 두 개인지 확인하고 목적 폴더를 골라 **여기에 복사**를 누릅니다. **모은 폴더 열기**로 두 복사본을 확인합니다.

[복사 메뉴가 없을 때](tools/file-list-to-excel/index.md#install)는 설치 옵션부터 살펴보세요.

## <span id="_15"></span><span id="_16"></span><span id="_17"></span>5. 교육 일정을 그림으로 저장하기 {#image}

[그림 복사·저장 설치하기](tools/image-copy-save/guide.md#install)

아래는 [Excel 달력 만들기](calendar/index.md)에서 2027년 1월 11일에 ‘오전반 교육’을 **회사** 일정으로 추가한 뒤 **12개월 미리보기**를 누른 화면입니다. 그림 저장만 연습할 때는 이 화면을 그대로 써도 됩니다.

<figure class="screen" markdown>
[![2027년 1월 달력의 11일 월요일 칸에 회사 일정인 오전반 교육이 적혀 있습니다.](assets/screens/january-preview.png){ loading=lazy }](assets/screens/january-preview.png)
<figcaption>1월 달력의 윗부분입니다. 11일 칸에 [회사] 오전반 교육이 보입니다.</figcaption>
</figure>

1. **Windows 키 + Shift + S**를 누르고 위 달력에서 날짜와 교육 일정이 보이는 부분을 캡처합니다.
2. 탐색기에서 저장할 폴더를 연 다음 **빈 곳**에서 마우스 오른쪽 버튼을 누릅니다.
3. **더 많은 옵션 표시 → 복사한 그림 저장**을 고르면 `그림_`으로 시작하는 PNG 파일이 생깁니다.

저장한 그림을 열어 마지막 줄까지 잘 보이는지 확인하세요. [그림을 문서에 붙여 넣는 방법](tools/image-copy-save/guide.md#copy)도 있습니다.

## <span id="_18"></span><span id="_19"></span><span id="_20"></span>6. 검토하던 줄로 돌아가기 {#bookmark}

[업무 책갈피 설치하기](tools/bookmark/index.md#download)

1. `교육연습.xlsx`를 저장하고 신청자 시트에서 **B4**를 선택합니다. 그 칸에 내용을 입력 중이라면 입력을 먼저 마칩니다.
2. 기본 단축키 **Ctrl+Alt+B**를 눌러 책갈피를 남깁니다. 스티커 제목을 두 번 눌러 ‘A03 출석 확인’이라고 적고 **Enter**를 누릅니다.
3. 다른 문서를 열었다가 스티커 왼쪽의 이동 버튼을 누릅니다. 목록을 쓰는 경우에는 책갈피를 선택하고 **Enter**를 누르세요.

같은 파일의 B4로 돌아옵니다. 그사이 행을 정렬하거나 옮겼다면 B4가 여전히 A03의 행인지 확인하세요. [파일을 옮겼을 때는 새 위치를 지정](tools/bookmark/index.md#repair)할 수 있습니다.

## <span id="_21"></span><span id="_22"></span><span id="_23"></span>7. 교육 폴더에 진행 상태 표시하기 {#state}

[FolderState 설치하기](tools/folderstate/index.md#installation)

탐색기에서 폴더 하나를 마우스 오른쪽 버튼으로 누르고 **더 많은 옵션 표시 → 업무 상태**를 엽니다. 지금 상황에 맞는 표시를 직접 고르세요.

| 폴더 | 상황 | 상태 |
| --- | --- | --- |
| 신청 안내 | 메일을 보냈고 수신 확인까지 마침 | 완료 |
| 출석 확인 | 중복 번호를 담당자에게 문의하는 중 | 진행 중 |
| 수료 처리 | 수료 대상자를 정하려면 출석부 수정이 필요함 | 확인 필요 |

폴더 이름은 그대로입니다. 아이콘이 바뀌지 않으면 **F5**를 누르세요. [표시를 없애는 방법](tools/folderstate/index.md#reset)도 있습니다.

<span id="_24"></span>명단을 반별로 나눌 때는 [오피스 자동화](tools/office-automation/index.md#split)를, 같은 이름의 자료를 여러 번 받을 때는 [다운로드 이름 유지](tools/download-version-manager/index.md)를 참고하세요.
