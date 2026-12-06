# クラス一覧

`Project/Sources/catalog.4DCatalog` のテーブルから自動生成される ORDA データクラスです。FileMaker の計算フィールド（`c_*`、年齢など）はダンプに含まれないため、専用エンティティクラスは置かず、フォーム側の reload/refresh メソッドで再計算しています。

### `Workers`

- パス: `Project/Sources/catalog.4DCatalog`（ORDA データクラス `Workers`、専用クラスファイルなし）
- 概要: 作業員 (FileMaker: 作業員). fmId keeps the original FileMaker 主キー UUID verbatim. Dates are real 4D dates (the source stored them as text).
- 属性:

  | 属性 | 型 |
  | --- | --- |
  | `id` | Longint |
  | `fmId` | Text |
  | `name` | Text |
  | `nameKana` | Text |
  | `occupation` | Text |
  | `note` | Text |
  | `birthDate` | Date |
  | `experienceYears` | Text |
  | `healthInsurance` | Text |
  | `pensionInsurance` | Text |
  | `employmentInsurance` | Text |
  | `foremanEducation` | Text |
  | `skillTraining` | Text |
  | `license` | Text |
  | `remarks` | Text |
  | `hireDate` | Date |
  | `address` | Text |
  | `addressTel` | Text |
  | `familyContact` | Text |
  | `familyTel` | Text |
  | `lastCheckupDate` | Date |
  | `bpLow` | Text |
  | `bpHigh` | Text |
  | `bloodType` | Text |
  | `specialCheckupDate` | Date |
  | `specialCheckupType` | Text |
  | `employmentInsuranceNumber` | Text |
  | `kentaiBook` | Text |
  | `postalCode` | Text |
  | `createdStamp` | Text |
  | `createdBy` | Text |
  | `updatedStamp` | Text |
  | `updatedBy` | Text |

### `Sites`

- パス: `Project/Sources/catalog.4DCatalog`（ORDA データクラス `Sites`、専用クラスファイルなし）
- 概要: 現場 (FileMaker: 現場). The FileMaker _flg_*_自社名利用 checkboxes became nthUseOwn/primaryUseOwn; the c_* calculation columns are recomputed in the forms.
- 属性:

  | 属性 | 型 |
  | --- | --- |
  | `id` | Longint |
  | `fmId` | Text |
  | `officeName` | Text |
  | `chiefName` | Text |
  | `primaryCompany` | Text |
  | `primaryRep` | Text |
  | `nthCompany` | Text |
  | `nthRep` | Text |
  | `nthOrder` | Text |
  | `siteName` | Text |
  | `note` | Text |
  | `nthUseOwn` | Boolean |
  | `primaryUseOwn` | Boolean |
  | `createdStamp` | Text |
  | `createdBy` | Text |
  | `updatedStamp` | Text |
  | `updatedBy` | Text |

### `SiteEntries`

- パス: `Project/Sources/catalog.4DCatalog`（ORDA データクラス `SiteEntries`、専用クラスファイルなし）
- 概要: 入場 (FileMaker: 入場) — worker x site join. siteID/workerID resolve the verbatim UUIDs through Sites.fmId / Workers.fmId at import time. The FileMaker c_受入教育実施年月日 calculation (entryDate when _flg_入場年月日と同じ) is recomputed in the forms.
- 属性:

  | 属性 | 型 |
  | --- | --- |
  | `id` | Longint |
  | `fmId` | Text |
  | `siteID` | Longint |
  | `siteFmRef` | Text |
  | `workerID` | Longint |
  | `workerFmRef` | Text |
  | `entryDate` | Date |
  | `trainingDate` | Date |
  | `sameAsEntry` | Boolean |
  | `createdStamp` | Text |
  | `createdBy` | Text |
  | `updatedStamp` | Text |
  | `updatedBy` | Text |

### `AppSettings`

- パス: `Project/Sources/catalog.4DCatalog`（ORDA データクラス `AppSettings`、専用クラスファイルなし）
- 概要: systemDefault (FileMaker: systemDefault) — single-row app/company settings feeding the roster header. The source システムロゴ container field was not extracted (see Documentation/Port-mapping.md).
- 属性:

  | 属性 | 型 |
  | --- | --- |
  | `id` | Longint |
  | `fmId` | Text |
  | `systemTitle` | Text |
  | `companyName` | Text |
  | `representativeName` | Text |
  | `createdStamp` | Text |
  | `createdBy` | Text |
  | `updatedStamp` | Text |
  | `updatedBy` | Text |

