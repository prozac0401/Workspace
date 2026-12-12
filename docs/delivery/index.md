# 배포·검증 안내

[보이는 칸 붙여넣기 0.2.1-rc.1 시작 셀 확장](visible-cells-paste-anchor-021rc1-20261021.md)은 후속 사용자 요청의 구현·검증·사전 공개 기록입니다. x64·x86 MSI 게시, 공개 다운로드 해시와 Pages 반영을 확인했으며 실제 검증 범위와 남은 제한을 별도로 기록합니다.

[보이는 칸 붙여넣기 0.2.0-rc.1 영역·MSI 검증·게시](visible-cells-paste-msi-020rc1-20261021.md)는 2026-10-21 사전 공개 릴리스와 자산3개 다운로드 해시 일치, Pages 배포·공개 안내 반영을 확인한 기록입니다. MSI 정상 수명주기 성공, 실제 클립보드 미검증과 설치 실패 롤백 문제를 구분하며 기존 일반 배포 0.1.2 기록을 보존합니다.

[정적 달력 1983~2099년 확장·운영 활성화](calendar-publication-20261011.md)는 최초 로컬 구현 이후 사용자가 승인한 후속 작업입니다. 2026-10-11 [PR #29](https://github.com/prozac0401/Workspace/pull/29)까지 병합됐으며, [GitHub Pages 운영 배포](https://github.com/prozac0401/Workspace/actions/runs/38112713824)의 build·deploy 성공을 2026-10-12에 확인했습니다. 단계별 검증과 미검증 범위는 해당 운영 기록과 PR의 실행 증거를 따릅니다.

[정적 달력 로컬 구현·검증](calendar-20261011.md)과 [PR 설명 초안](calendar-pr-draft.md)은 2026-10-11 최초 작성 당시의 미배포 구현·검증 기록입니다. 당시 원격 미반영·미실행 항목은 그대로 보존하며, 이후 승인된 실제 운영 배포와 구분합니다. 현재 달력의 배포 상태는 위 후속 기록을 따릅니다.

[2026-10-07 공개 문구 정리](public-wording-20261007.md)에서 경고·면책·그림 표기 제거와 실제 게시 확인 결과를 읽을 수 있습니다.

현재 공개된 설치 파일과 당시 확인 기록을 구분해 안내합니다. 기존 도구는 **2026-10-05에 GitHub의 배포 페이지를 확인한 결과**입니다. 오피스 자동화 도구는 **2026-12-11(KST)**에 0.3.2 안내로 갱신했습니다. 업무 책갈피는 **2026-10-06의 0.2.10 공개 릴리스 확인**과 별도로 **2026-10-16에 0.2.14 정식 릴리스·검증 근거를 확인**했습니다. [0.2.14 안내 갱신 기록](bookmark-0214-document-review-20261016.md) · [기존 호환성 안내 기록](bookmark-0213-document-review-20261015.md)에서 문서 검증과 Pages 반영 상태를 구분합니다. 내려받은 파일 관리는 **2026-10-06에 게시된 0.2.1 정식 릴리스**를 **2026-10-12에 확인**해 반영했습니다.

업무 책갈피 **0.2.22 정식판**은 **2026-11-27 08:48(KST)**에 공개됐습니다. [옮긴 파일·폴더의 위치를 다시 지정](../tools/bookmark/index.md#repair)하거나 [일반 웹페이지의 주소를 수정](../tools/bookmark/index.md#edit-url)해 기존 메모·색상·폴더 소속을 이어 쓸 수 있습니다. 0.2.20·0.2.21은 같은 DB v9를 사용합니다. 0.2.19 이하에서 업데이트하면 첫 실행에서 기존 DB를 백업한 뒤 v9로 이전합니다. 이전 버전으로 돌아갈 때는 [DB 형식별 복원 절차](../tools/bookmark/index.md#rollback)를 확인하세요.

오피스 자동화 도구 0.3.2는 소스 회귀 테스트 125개와 하위 사례 115개를 통과했습니다. 실제 Excel에서 합본 수식 재계산과 숨긴 값 처리를, PowerPoint에서 표 치환과 원본 보존을 확인했습니다. 폴더형과 단일 EXE는 밝은·어두운 테마에서 시작과 종료를 확인했습니다. 단일 EXE의 첫 밝은 테마 검사는 한 차례 재시도했습니다. 두 ZIP의 파일은 각각의 배포 폴더와 대조했습니다.

## 현재 공개 버전

| 도구와 버전 | 배포 상태 | 설치·사용 안내 | 배포와 확인 기록 |
|---|---|---|---|
| FolderState 0.1.3 | 일반 배포 | [설치·사용·문제 해결](../tools/folderstate/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/folderstate-v0.1.3) · [일반 배포 전환](stable-tools-release-20261005.md) · [설치·복구·제거 확인](folderstate-lifecycle-20260926.md) |
| Excel 명단 비교 0.2.2 | 일반 배포 | [설치·사용](../tools/excel-list-compare/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/excel-smart-list-compare-v0.2.2) · [0.2.2 제작·확인 기록](../../tools/ExcelSmartListCompare/docs/STABLE_RELEASE_REPORT.md) |
| 선택범위 내보내기 0.1.0-rc.11 | 평가판 | [설치·사용](../tools/excel-selection-export/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/excel-selection-export-v0.1.0-rc.11) · [rc.11 확인 기록](excel-selection-export-rc11-20261003.md) |
| 파일 목록을 Excel로 1.2.3 | 일반 배포 | [설치·사용](../tools/file-list-to-excel/index.md) | [2026-12-13에 확인한 배포 페이지](https://github.com/prozac0401/File-List-To-Excel/releases/tag/v1.2.3) · [초기 버전의 시험용 폴더 확인](filelist-synthetic-20260927.md) |
| 보이는 칸 붙여넣기 0.2.0-rc.1 | 사전 공개 · MSI | [설치·사용](../tools/visible-cells-paste/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/visible-cells-paste-v0.2.0-rc.1) · [영역·MSI 검증·게시 기록](visible-cells-paste-msi-020rc1-20261021.md) |
| 보이는 칸 붙여넣기 0.1.2 | 기존 일반 배포 | [설치·사용](../tools/visible-cells-paste/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/visible-cells-paste-v0.1.2) · [0.1.2 확인 기록](visible-cells-paste-012-20261003.md) |
| 업무 책갈피 0.2.22 | 일반 배포 · MSI·포터블 ZIP | [설치·사용](../tools/bookmark/index.md) | [배포 페이지](https://github.com/prozac0401/BookMark/releases/tag/v0.2.22) · [MSI](https://github.com/prozac0401/BookMark/releases/download/v0.2.22/WorkBookmark-0.2.22-win-x64.msi) · [ZIP](https://github.com/prozac0401/BookMark/releases/download/v0.2.22/WorkBookmark-0.2.22-win-x64.zip) · [SHA-256](https://github.com/prozac0401/BookMark/releases/download/v0.2.22/SHA256SUMS.txt) · [검증 범위](#workbookmark-0222-verification) |
| 그림 복사·저장 0.2.1 | 일반 배포 | [설치·사용](../tools/image-copy-save/guide.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/image-copy-save-v0.2.1) · [0.2.1 제작·확인·게시 기록](image-copy-save-021-20261003.md) |
| 내려받은 파일 관리 0.2.1 | 일반 배포 | [설치·사용](../tools/download-version-manager/index.md) | [배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/download-version-manager-v0.2.1) · [0.2.1 정식 Release·Pages 게시 기록](download-version-manager-guide-update-20261006.md) · [0.2.0 당시 설치·파일 보존·게시 기록](download-version-manager-watcher-release-20261004.md) |
| 오피스 자동화 도구 0.3.2 | 일반 배포 | [받기·사용](../tools/office-automation/index.md) | [Workspace 공개 배포 페이지](https://github.com/prozac0401/Workspace/releases/tag/office-automation-tools-v0.3.2) · [이전 0.3.1 배포·문서 게시 기록](probpacker-031-publication-20261006.md) |

기존 도구의 설치 파일에는 전자 서명이 없습니다. 오피스 자동화 도구 0.3.2의 폴더형·단일 EXE는 자체 서명입니다. 다른 PC의 신뢰를 보장하지 않습니다. **일반 배포**는 GitHub에서 평가판 표시 없이 제공한다는 뜻입니다. 모든 환경에서의 확인이나 회사별 사용 승인을 뜻하지 않습니다. 평가판의 알려진 문제와 아직 확인하지 않은 환경은 내려받기 전에 설치 안내에서 읽으세요.

FolderState 0.1.3과 업무 책갈피 0.2.8은 기존 설치 파일을 그대로 일반 배포로 전환했습니다. 이 전환을 위해 새 파일을 만들거나 설치 시험을 다시 실행하지 않았습니다. Excel 명단 비교 0.2.1은 바뀐 파일에서 비교·설정·복구와 정상 종료를 확인했습니다. [2026-10-05 배포 기록](stable-tools-release-20261005.md)은 새 확인, 재사용한 근거, 사용자 확인과 남은 한계를 구분합니다.

[순차 처리 백로그](WORKSPACE_Tool_Backlog_20260926.md)에서 로컬 후보와 공개 버전의 차이·남은 작업을 확인합니다.

[2026-10-05 문서 리뷰 반영과 교육 업무 안내 게시](document-review-20261005.md)에서 이번 문구·예시·최신 배포 대조와 실제 Pages 확인 결과를 읽을 수 있습니다.

[2026-10-05 교육 업무 예시 화면 제작·확인](education-example-screens-20261005.md)에서 설명용 그림의 제작 방식과 실제 확인 범위를 읽을 수 있습니다.

<a name="workbookmark-0222-verification"></a>

## 업무 책갈피 0.2.22 검증 범위

| 구분 | 확인 결과 |
|---|---|
| 제품 릴리스의 자동검사 | 릴리스 커밋의 자동검사 1,229개 통과. 작업 프로세스 통신과 PDF 통신 검사에서 첫 시도에 시간 초과가 발생했습니다. 같은 바이너리와 제한값으로 재실행해 각각 17/17, 28/28을 통과했습니다. 배포용 작업 프로세스 검사도 6/6을 통과했습니다. |
| 제품 릴리스의 MSI 검사 | 54/54 통과. MSI를 관리 추출해 모든 파일의 SHA-256을 빌드 원본과 대조했습니다. |
| Windows 실기 | 릴리스 검증에서 실제 Windows 계정의 설치·제거·재로그인은 미실행입니다. 이번 문서 검토에서도 실제 Windows 설치·업데이트와 두 수정 기능의 화면 조작은 실행하지 않았습니다. |
| Workspace 문서 검토 | [0.2.21 문서 갱신](https://github.com/prozac0401/Workspace/pull/39)을 바탕으로 메뉴 표시 조건, 적용 버튼과 실행 취소를 릴리스 소스에 대조했습니다. 공개 자산 6개를 내려받아 크기·SHA-256을 GitHub 릴리스 메타데이터와 비교했고, 체크섬 목록의 6개 항목(ZIP 안의 `WorkBookmark.exe` 포함)도 모두 일치했습니다. |

0.2.22에서 내려받은 Windows x64 배포 파일의 지문은 다음과 같습니다.

| 파일 | 크기(바이트) | SHA-256 |
|---|---:|---|
| `WorkBookmark-0.2.22-win-x64.msi` | 76,782,933 | `0653d9a6e358dc6b06a5179b882944df2a62fe4fe5dba0d2d121f8348f3d0ac2` |
| `WorkBookmark-0.2.22-win-x64.zip` | 117,104,026 | `e519b0b18a37cc2723fd5e3e50daaebc1a13d31cdde11c32f07fc5accf82cc52` |

[제품 릴리스와 재실행 결과](https://github.com/prozac0401/BookMark/releases/tag/v0.2.22) · [MSI 검증 JSON](https://github.com/prozac0401/BookMark/releases/download/v0.2.22/WorkBookmark-0.2.22-win-x64.validation.json) · [메뉴 표시 조건](https://github.com/prozac0401/BookMark/blob/8363c07f612b76c8ca31ba8ffbd1573c80b7e01f/src/WorkBookmark.App/UI/UiStyle.cs) · [파일·웹 주소 수정 처리](https://github.com/prozac0401/BookMark/blob/8363c07f612b76c8ca31ba8ffbd1573c80b7e01f/src/WorkBookmark.App/BookmarkApplicationContext.cs) · [주소 저장과 실행 취소](https://github.com/prozac0401/BookMark/blob/8363c07f612b76c8ca31ba8ffbd1573c80b7e01f/src/WorkBookmark.Storage/SqliteBookmarkRepository.cs)

로컬에서 `python -m mkdocs build --strict`와 `python scripts/check-site.py site`를 실행했습니다. 공개 문서 22개, 기존 주소 리디렉션 2개, 404 페이지, 검색·사이트맵 및 내부 링크 검사를 통과했습니다. 다운로드 그림의 데스크톱·모바일 SVG와 대체 텍스트, 배포 기록에서 연결하는 절의 앵커를 확인했습니다. 변경한 문구에 포함된 외부 링크 14개가 HTTP 200을 반환했습니다.

<a name="workbookmark-0221-verification"></a>

## 업무 책갈피 0.2.21 검증 범위

제품 릴리스의 **전체 자동검사 1,218개**가 통과했습니다. 다중 선택·드래그 집중검사 **45개는 전체 수치에 포함**됩니다. **MSI 구조 검사 54/54**와 관리 추출 후 파일 지문 대조를 통과했고, 공개 자산 6개의 서버 SHA-256과 크기가 릴리스 검증 기록과 일치했습니다. [0.2.21 릴리스 검증 기록](https://github.com/prozac0401/BookMark/blob/76f53a18fd2c7c9153a289b2f6424bb445eee9e3/docs/evidence/release-0.2.21-2026-11-13/release-verification.json) · [MSI 검증 JSON](https://github.com/prozac0401/BookMark/releases/download/v0.2.21/WorkBookmark-0.2.21-win-x64.validation.json)

**0.2.21에서 사람이 직접 수행하는 Ctrl 다중 선택·드래그, 한글 IME 입력, 혼합 배율 모니터 간 이동, 실제 MSI 설치·업데이트·제거·재로그인 전주기는 미실행**입니다. [0.2.20 실기 기록](#workbookmark-0220-verification)은 해당 버전의 확인 결과입니다.

Workspace 문서 검토에서는 MkDocs strict 빌드와 사이트 내부 링크 검사를 통과했습니다. 0.2.21 릴리스·다운로드·검증 기록 링크의 HTTP 응답과 공개 자산 6종의 크기·SHA-256을 GitHub 릴리스 메타데이터와 제품 검증 기록으로 확인했습니다.

<a name="workbookmark-0220-verification"></a>

## 업무 책갈피 0.2.20 검증 범위

0.2.20은 2026-11-06 23:20(KST)에 공개됐습니다.

제품 릴리스 기록에서 **자동검사 1,164개와 MSI 구조 검사 54/54 통과**, MSI 관리 추출·파일 지문 대조, 배포 자산 6개의 서버 SHA-256·크기 일치를 확인했습니다. 사람이 실제 제품 창에서 폴더 묶기·이동·분리·되돌리기, 100%↔125% 배율 이동, 한글 저장·취소·자동 저장을 확인한 범위는 실기 기록에 남아 있습니다. [최종 릴리스 검증 기록](https://github.com/prozac0401/BookMark/blob/8e1da41bf54daf257949a34c49fd9840c04ef1e7/docs/evidence/tree-policy-2026-11-06/release-verification.json) · [제품 창 실기 기록](https://github.com/prozac0401/BookMark/blob/v0.2.20/docs/evidence/tree-policy-2026-11-06/README.md)

**실제 MSI 설치·업데이트·제거·재로그인 전주기와 Office·탐색기 50회 실기 행렬은 0.2.20에서 미실행**입니다. 위 검사 수치는 제품 릴리스의 결과입니다. 당시 Workspace 문서 검토에서는 MkDocs strict 빌드와 로컬 링크 검사를 수행하고, 다운로드 URL과 게시 자산 6종의 크기·SHA-256을 GitHub Release 메타데이터와 제품 검증 기록에서 대조했습니다.

이전 안내와 확인 근거는 [0.2.19](bookmark-0219-document-review-20261105.md) · [0.2.18](bookmark-0218-document-review-20261103.md) · [0.2.9·0.2.10](bookmark-0210-publication-20261006.md) · [0.2.8](bookmark-028-publication-20260927.md) 기록에서 확인할 수 있습니다.

## 개발·게시 절차

- [기존 삽화·그림·표 시각 구성 개편](tool-visual-refresh-20261006.md)

- [전체 도구 챕터별 삽화 통합·게시 (2026-10-06)](tool-illustrations-publication-20261006.md)
- [File List to Excel의 AI 대화 기반 정리 사용 예 반영](file-list-ai-organization-20261006.md)

- [FolderState 빌드와 패키지 검사](build.md)
- [GitHub Pages 공개 범위와 검증](pages.md)
- [상용 배포 품질 기준](quality.md)
- [변경 이력](changelog.md) · [누적 검증 기록](verification.md)

## 이전 기록

아래는 각 날짜에 사용한 파일의 확인 기록입니다. 현재 버전의 새 시험 결과로 합산하지 않습니다. 당시 실패와 미실행 항목도 그대로 보존합니다.

- [DownloadVersionManager 후속 검증](download-version-manager-followup-20260930.md) — 완료 순서 보완, Host 82/확장 38, native lifecycle 15, 실제 Windows CI PASS; Windows 11 late 설치 실패와 browser 관문은 미완료

DownloadVersionManager 0.1.0은 공개 릴리스 전의 [평가 후보 기록](download-version-manager-evaluation-20260930.md)입니다. 단일 MSI 후보와 자동시험을 만들었으며 브라우저 스토어 배포·활성화와 실제 E2E는 별도 관문입니다. 기존 도구의 출시 판정을 변경하지 않습니다.

그림 복사·저장의 [0.2.0 보존 보완과 정식 릴리스 작업](image-020-release-20260927.md)에서 외부 호스트에서 같은 0.2.0 MSI의 전체 보존 시험 **32 PASS / 0 FAIL / 0 NOT RUN**을 확인했습니다. HKLM·HKCU 충돌 차단, 외부 수정 보존, 복구·업데이트·제거와 실패 롤백을 통과했고 합성 시험 등록을 정리하며 업무 자료 역할의 fixture는 보존했습니다. 기본 위치 최종 설치도 msiexec 0으로 PASS했으며 재시작 요구와 Explorer 강제 재시작은 없었습니다. 기본 설치본의 실제 탐색기 복사·저장 대표 확인도 PASS했으며, 저장 후 최종 행 선택은 미확인입니다. [0.2.0 정식 Release](https://github.com/prozac0401/Workspace/releases/tag/image-copy-save-v0.2.0) 게시와 공개 MSI·체크섬 검증을 완료했습니다. Pages 안내 배포와 실제 공개 URL·검색·사이트맵 검증도 완료했습니다.

공개 선택범위 내보내기 rc.10은 [Undo 수정](excel-selection-export-undo-20260926.md)과 [종료 재검증](excel-selection-export-lifetime-20260927.md)·[설치 수명주기](excel-selection-export-installer-20260927.md)를 별도로 기록합니다. 검증한 동일 파일을 평가판으로 게시했으며 [게시 결과](backlog-releases-20260927.md)를 따릅니다.

- [업무 책갈피 0.2.2 배포·Pages 반영](bookmark-022-publication-20260922.md)
- [업무 책갈피 0.2.1 배포·Pages 반영](bookmark-021-publication-20260922.md)
- [Excel R11 게시·검증](../../tools/ExcelSmartListCompare/docs/RC11_TEST_REPORT.md)
- [Excel RC10 게시](../../tools/ExcelSmartListCompare/docs/RC10_PUBLICATION_20260920.md) · [전체 흐름 판정](../../tools/ExcelSmartListCompare/docs/RC10_END_TO_END_REPORT.md)
- [2026-09-17 도구 다운로드·문서 통합](tools-release-20260917.md)
- [2026-09-14 설치·실행 검증](tools-release-20260914.md)
- [FolderState 0.1.0~0.1.1 화면 기록](../tools/folderstate/quick-guide.md)
- [Excel RC9 게시·검증](../../tools/ExcelSmartListCompare/docs/RC9_APPROVED_RETEST_20260917.md)

과거 기록은 당시 파일의 증거입니다. 현재 버전의 사용법이나 최신 시험 결과로 해석하지 않습니다. 초기 Excel 지시와 소스 압축본은 [원본 보존 폴더](../../tools/ExcelSmartListCompare/archive/README.md)에 있습니다.

[보이는 칸 붙여넣기 단일 EXE](visible-cells-paste-single-20260927.md)는 실제 Excel 후속 확인을 마친 동일 파일을 게시했습니다. [항목별 릴리스 기록](backlog-releases-20260927.md)에서 설치 자산과 Pages 결과를 확인합니다. ImageCopySave의 이전 MSIX 초안은 과거 설치 신뢰 오류 기록입니다. 이전 무서명 관리자 MSI 0.1.1은 [설치·대표 클래식 메뉴 검증](image-classic-msi-20260927.md)을 완료한 범위가 있습니다. [당시 배포 준비 판정](image-release-readiness-20260927.md) 이후 보존 보호를 보완했으며, 0.2.0의 실제 인수와 정식 Release 게시 결과는 [후속 작업 기록](image-020-release-20260927.md)을 따릅니다. 공개 MSI 다운로드와 Pages 설치·사용 안내를 제공하며 실제 공개 검증을 완료했습니다.
