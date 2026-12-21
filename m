Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52379.1797867284051059189
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=x1IFEUOT;
 spf=pass (domain: siemens.com, ip: 52.101.65.45, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jt0ecrEyDUK2eeb6KHBa5ZcGDkSJBzy6GRNV9HUxCunjHg1pqW/9hgIf+yDJr7NGgfXaAQ0GQ+Ks4cj0hVyB044jN3YXFBu96c4cE9qY0e8+AQK55W73KQgTDyb4jVNVzeHkT8aIRNZEQc9jh1wOAFpqE5BKiO22Jlzq4tMHwZRXJFaCZU3Ap7RllvtsrVADSuzqPY17H3K7KT3teF5LGJBy9LyuenM4QfN/lzG/ayUtdcPw//xmtQKfKtAf64vadyuDBmsqEPGQCDgANj+vV7J/jlWwG+0kmU/7bIM50H2kK32MiFAF10s2gbGQQlfFyusQu3KWMUKVzDHGcHvFfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qC/TEioclAF5qdHBkdtnsYtFRbAyXcGKrs9MMReWogE=;
 b=yxcu9M4u+NlJO36EO7f/6d2mML0nj7Nkw1ThdP1zugRV25ohcS/Z1owdDp7tUbdtmcaQdLUMgyBcezgYHdZaEaGzdhvtx37yvo0RwV1q6ibBxEcPDlb4E9EnFa1hZ1CweJ1ctCNcZ9trS8iFwqArwHZsTAA9zTwhXfawjkYtpOooVcZrVPezquYX1ywZdMpPD3H3Aye2lAYlylYkewsWwitL0aTxgI2Y7mi2j2OT/JIt0RFMenmaJRvQPs/2BK4t5SynqPLqG6hZ5s1KkukyGwK2arxzKSOsOWbNWIQWrZYsqYZUIJ/f3J9ZP2NE/vkyGPOB9LpWmgjJjCEtQNcS2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qC/TEioclAF5qdHBkdtnsYtFRbAyXcGKrs9MMReWogE=;
 b=x1IFEUOTEFiXhoJEDi9RCWp55twm2PmCjm5D5AHaFAkzHor2GoYVBpWvqMMfOMeIzWXuHPDWi2Cx8bBXrm6P04gnPVoq3YQC23p+dFdEhgDJ4LBueFwrsYA8OtO+Ix1w2tZsE2GADtp8OuvoMz15GT/TrdvRDPoZpeiosDtJjyJGUwfPf/I3WwhnX9DYRXwIR9+sPE6r9pT9BuNPzbEPjtpt5/ko25pAgHYvcjRQlriQ4uSW8t9jU54fvRQLP5QjGkfxL0hU/4+UUTi2zDEuCCjTWcdl/nQmmCaz2sVhr7w+rjW2NLP3ZRHKJZ9FVEEzJYcyJuOOsHYGghfRaQSYhQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by BESPR10MB642167.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:38 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:38 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 1/7] ci: share the common job rules in templates
Date: Mon, 21 Dec 2026 16:34:25 +0100
Message-ID: <20261221153431.905532-2-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|BESPR10MB642167:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2d01e29f-d5d0-4946-91db-8bbc5fed22ad
request-id: 21a753d5-bfb1-49c5-e12b-08df5f77eca0
X-MS-Office365-Filtering-Correlation-Id: 21a753d5-bfb1-49c5-e12b-08df5f77eca0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|55112099003|261102130727099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|261022115727099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: 5z3H9uHHDDTjevcPU7/JV6tmPcMNDr6j7Ex0mku6f7d8TSG1HcDVwFIF6wTvh97GdfMr2KnGMf6xOIdNZAE+aDiGFlH7e95mmd2K48H3sZq6SLTnJFciycHziuMQ2DnCneQQ5XVB2BdeZJ7QdLOV5GN3MhlJGTNA/lu+imi1VS+ifLiqTE8RxyERyixbHSXoc1dl2YjCRwH1NmVS45IStdwa7U0pejlvBzM4xeHtKBmFwiPXWZDdxs8tcnB0Pxb7NmHNo5lb2aWxYJpc3OgPGSYnVo7dwp2slHO2Plg7hJGbUAQ/4io+kZQKDMyuyKAbpZrYpVr9avuXNtWYAamxHwi29ZY+JT72ImxjXFkKM3U17G5RgJH1m6rRG6dLnUj1RKI5HiHZDuwJCiveClAOJ58egSKKDUD7QeBWFqF/9PUB0EjFuEf9gwNnWJKU6jy5UZKI/pqE9hJqtfiSwM3GN1hcsfx1K8T4tPVoN16YZY4NS21y6IHVYTpkYNn5KKAYcTwRMOFAbIs9Da+xtZTa0xnFrcePbwmO4ccnfkknoq/+1K/SnSHGF1hvYYuC1y4jQA05wd4NkjITgXBj1OzcWrvPH2mYav3CqKes0it+SkY6XneS6vV2+ygZKYgx7FHn13wY4WTuCBHouoWt9uRGpI8rRtpMLD7wPoV4Zlbi5K0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(55112099003)(261102130727099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022115727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?D5lngInh/cjxYg0NO24UFZGbPFkcMvWms+BYj08cugiVMlkUZffYwjzlXIXv?=
 =?us-ascii?Q?SYBTU4WYm1ERKVec8K8bW49Qg0A/zGJqk6NlGgur8wpkO9wF5x6/dFjsQVIH?=
 =?us-ascii?Q?3jQD5hVvguKJVddiB77vELD15WG2aMbvu5SD3GRHQIitvF1u+Mi/reuI+QMo?=
 =?us-ascii?Q?03ZCZSAOLtiZMmF4fWu5S1xyirPVO8wp/bsTsHRXOhqLpe2qUBpCeLIDAqdY?=
 =?us-ascii?Q?DSRSPV3uwja7y+53py5e8oPSsuptVn98N11i2AEHU4kO4tIP8jhh2nMwq61a?=
 =?us-ascii?Q?4UK46AlQ//Hqv4H1mESHfvYMOIVjZpgbMkqH1Cgm6Yo1efi2CCfzIlhvbo60?=
 =?us-ascii?Q?T4RbWnjxCdqN4C+SBS4NbgH1a3ZdJ1uHcxJxX8lLoXK3kC4xat2DVPMvCZki?=
 =?us-ascii?Q?4d+KIY/rthMKENQr+tT90YlgH/OX+EdUEFdmKJtj2qV21kREls7GiWQaUEOg?=
 =?us-ascii?Q?9YVYbLVK4DtlcVngl45h4gLeSjtB5oNJl0Oa5tJGODGrGAzAwnOXZ/lHrakK?=
 =?us-ascii?Q?1dn8bqsB9jaR+d6wdpJN1LHoF8Od2LB4Blok/dadZXnNfCpgCrr13SXjTZaE?=
 =?us-ascii?Q?Fjpxiyq8d4QJB+U9QVFwrtPhfC9W/Y6WlyOUJ8hIrh2vwM9g8ksMg33cw1zB?=
 =?us-ascii?Q?4M/BzoOFarXIZuhtfUo8RNCXYVDWwBhLcxvsuQCWIOo4Ifr6qAVNgeKITCV3?=
 =?us-ascii?Q?WPLpDCm8hie93X3Ku7jNwhuTaT2QTe6WUqzEXe9gys9F/2X6LK7CuCUxlNGB?=
 =?us-ascii?Q?Q/W9da95hopYIFrH7QcvwyCskurq0bjyw97X/ZE4FQRswiOlNm02iXhrNaBV?=
 =?us-ascii?Q?BFo031mpn66mEzxg2/r3k9+O5JgMRtv1ZtTI1+twqn2zKMO0puv2Sm1eNMG1?=
 =?us-ascii?Q?Sj+JTHGrTQKoBK7vsIVB9aL1MaCvVgoeBglDMzim7FnLVGryBZE3ATIfy0Um?=
 =?us-ascii?Q?xe3dBGhQI5n+cwvuyABRZZzdfYVQGRBngxDO3A9TH1c0DjDbV5ldcckTTdz7?=
 =?us-ascii?Q?D2D3hrVjEkoHB5UoEVxekbtWQIQ9q02S5znL/JAOV3SrSLU4WgIrWM68mlrL?=
 =?us-ascii?Q?Vhte8Qu73HjdcaB6snOyOki8yteNbrBxKrTOxflmcivRcP6F3xpyiZ4n4aCx?=
 =?us-ascii?Q?KOPVHqP7d70kyW/e639XOZTFnjX1cSKQxq/mMrhQzqDbvRlNdYclmU1v2SN3?=
 =?us-ascii?Q?jfYhGGD+G3NeSaE7dqThpNAjOH9p5OuWSgq3IxMbmxOHIrUV6WW1n1LgREci?=
 =?us-ascii?Q?ekAZxKcUqUY0kr67GTNktudmOjdCWD5D1IEnmeixgHGNpm79i1L/eunfnp7F?=
 =?us-ascii?Q?npKKNZ0x+y00Z7cacR0nixuXtc+EaQsoIW9ANhZu5PY9LoAxW0IoEX29TU9l?=
 =?us-ascii?Q?/U1qxxdcci0GzcRmOoainzzDeryCMsV5CouoaC/WuqW209lg4Ou1wBG7Iuvu?=
 =?us-ascii?Q?42m3BP2d28dcMwXTfv7tl7J+Ob089fO24+PqPJMGSAIrgfftjJWEnhjNRxEP?=
 =?us-ascii?Q?1mlnmCXu5FwYaQE9oJ52R2VpANtrXWDo1/NJuc8bBCRDcDob0ZvBzSgGeFTx?=
 =?us-ascii?Q?xD95z2qv1L38vYS3kuQOII2M1UkN2MY49nBd4SW5YD5zGnR4K7eO77xUUIXU?=
 =?us-ascii?Q?oI0MCmxeUDX0U5AVpnWWNkKF8pIA69WfSmJUgI8U+VQfx4CQHJp+0UmZCHxw?=
 =?us-ascii?Q?tfG4sUUJafYQaaNE1pkJu43eE/bOyKT3DZ8WTwXGhhJrAhSI+Y8qV06GFCIE?=
 =?us-ascii?Q?CxYl077LMX3W1F9XpvDiAIdNoViCbZM=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21a753d5-bfb1-49c5-e12b-08df5f77eca0
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:38.7006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JhUmEVwLhaDZ7j/AFSULwWDj4/nb4YBp+vJ8OaxwKP5KeCsIScpd5kBYU5cG5iEl44BAqvUC5rrMOBc6aSuwWhP9O/8KrQAnshTBTntjsWs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB642167
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25455
Content-Type: text/plain; charset="utf-8"

The rule that skips a job for tags was repeated in every job with its
own rules, and the sid and forky jobs repeated the same rules for
unstable releases. Move them to the hidden jobs .skip_rules and
.unstable_rules.

The resulting rules of all jobs are unchanged.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml | 42 ++++++++++++++++++------------------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index b560fc85..229cb652 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -49,11 +49,22 @@ default:
     - export AWS_SECRET_ACCESS_KEY=3D$AWS_SECRET_ACCESS_KEY
     - export DISTRO_APT_PREMIRRORS=3D$DISTRO_APT_PREMIRRORS
=20
-.build_base:
-  stage: build
+.skip_rules:
   rules:
     - if: $CI_COMMIT_TAG
       when: never
+
+.unstable_rules:
+  rules:
+    - !reference [.skip_rules, rules]
+    - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
+    - if: $CI_COMMIT_BRANCH !=3D "master"
+      when: never
+
+.build_base:
+  stage: build
+  rules:
+    - !reference [.skip_rules, rules]
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
       when: never
     - if: $CI_COMMIT_BRANCH !=3D "master"
@@ -375,11 +386,7 @@ build:qemu-amd64-secure-boot-buster:
   extends:
     - .build_base
   rules:
-    - if: $CI_COMMIT_TAG
-      when: never
-    - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
-    - if: $CI_COMMIT_BRANCH !=3D "master"
-      when: never
+    - !reference [.unstable_rules, rules]
   allow_failure: true
=20
 build:qemu-amd64-base-sid:
@@ -426,11 +433,7 @@ build:qemu-arm-base-sid:
   extends:
     - .build_base
   rules:
-    - if: $CI_COMMIT_TAG
-      when: never
-    - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
-    - if: $CI_COMMIT_BRANCH !=3D "master"
-      when: never
+    - !reference [.unstable_rules, rules]
   allow_failure: true
=20
 build:qemu-amd64-base-forky:
@@ -476,8 +479,7 @@ build:qemu-arm-base-forky:
   stage: test
   image: $LAVACLI_IMAGE:$LAVACLI_TAG
   rules:
-    - if: $CI_COMMIT_TAG
-      when: never
+    - !reference [.skip_rules, rules]
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
       when: never
     - if: $CI_COMMIT_BRANCH !=3D "master"
@@ -801,11 +803,7 @@ test:qemu-arm-swupdate-apply-same-image-swu:
   extends:
     - .test-cip-core
   rules:
-    - if: $CI_COMMIT_TAG
-      when: never
-    - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
-    - if: $CI_COMMIT_BRANCH !=3D "master"
-      when: never
+    - !reference [.unstable_rules, rules]
   allow_failure: true
=20
 test:qemu-amd64-IEC-sid:
@@ -842,11 +840,7 @@ test:qemu-arm-IEC-sid:
   extends:
     - .test-cip-core
   rules:
-    - if: $CI_COMMIT_TAG
-      when: never
-    - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
-    - if: $CI_COMMIT_BRANCH !=3D "master"
-      when: never
+    - !reference [.unstable_rules, rules]
   allow_failure: true
=20
 test:qemu-amd64-swupdate-forky:
--=20
2.56.1

