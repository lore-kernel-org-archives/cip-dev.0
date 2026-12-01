Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=X8xhConb;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTmR87eqbijz0XzDr97wjrjkcyW+7XKNgTwM72JzDPuwqTWLkV2KD9C4/1TR+TlhrmgCLPyb9pQiR2p1SYmxnz361GIkgAS+D59MSRE7/WfHmbQjijgu4DykNYNbMvgj57VZvUF2zIM4B3/MeKqc88uJj4RVBAuENx+OMqrE6KHt4ZVoI0tvyrEBXmkZjNM8WOU9MN+R4UyvQ/BOcpzOjopxcOYFeevqtRd3mb6/2Lavu0gr90XRnqJUpuRgt3oCo3VTcjeKLNJQZq56GP4Ya/zTrBp9kqC7n8lfJgF0a99yOvr3PGbMSEDQxlKh8UKXddgi3LNbVpUIxuxuQIxPUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YEaolgt+89kJZPjKGlOp9solewCGzyCtbsL8BTUHw0k=;
 b=Qiwq2Fw8na9+egas0AyYkGhVlKPMnk/wnBB5CXnGBtWtwG861CMqaSEf8atNiQBBV3Chmfilu2UJHVGi5xPK3QY4CZY/RcaLp110Tm78r9f6Y0plxWT6yJaW1o9Yrs1jERFRL7iX+P+2oSUegdCdbulL0F8zhSCjIcx3jWuzfe/rwacUqMjSMUK2NWiqY94CeuVLC07ZwjlpUxtb8NkQPoGLozPYGQexvTXOchqb2VQDyhGpKzXbUpm3rhtcqxDNOh2XA7vGqKh9Vp4GmTqgxIuRugXuKortBHg9xwlp3lPxCIH/U1wvolkmlpRTSXUQffsUXP5zY9HZZ3m5oSBhLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YEaolgt+89kJZPjKGlOp9solewCGzyCtbsL8BTUHw0k=;
 b=X8xhConbiyZyY3KEoZvXoKKqhos6Dhqp0upWm81sWjoqPp35a9RxdZld1evVrkmPkbe4o1l7ILnrgBB+KiLRVlw9CBOU/stWRyadmYCjZvip40pnERViEFLdp35HKcMKAZL8YN4DiTnnA/LDkyaw5DtdQdvSWLOQ981KcSRhvyKFpYIeMkS8PeiHASiuGi5/l/ErjNk5ufiqpi3mxjI+VKODPE0wT9Ocny89TLP1B6I8RWKEy95kAJU9IQp3QVBFxbiaO4EpgVLQB5vaqJSQnKGtMlgIqwRVtyXOAGRvZmIN7jm8U+4/est7Kgcm6ISrXBJpxiWke4z8BD8PD2ok9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6619.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:16:03 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.008; Tue, 1 Dec 2026
 14:16:03 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v2 04/10] ci: allow building the lavacli container from a web pipeline
Date: Tue,  1 Dec 2026 15:15:46 +0100
Message-ID: <20261201141553.379881-5-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR3P281CA0173.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a0::15) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB9PR10MB6619:EE_
X-MS-Office365-Filtering-Correlation-Id: bd372149-d905-4adb-5b48-08df4fb5a101
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261009223027099003|22082099003|18002099003|55112099003|10067099003|56012099006|261021121427099003|261022075727099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: GBhalTg5TKKDTBWB71ZyKs4KmxybtlxRHhsbP8ivY27hipPTuyYB4l8mPgDh8lSc5I+PqcOYAt1FUSbzcQqQ3wQ5S/vSMKwGJG2R2kkZPD1+6BnDDaU8cDaoYBUpO24Zw2sC5RY08oSFLBInMcv+3b0Z5iVQMVIq+c3qi3RVjmqnluwRWeFwJ9TlhwKEU5QM28MdhxgsaVhIPQK/gMkhEjEBDk5sxmVTKdrhqqkZBoyjDYcd/lfoklJZmMKu2+p7NGQEJsAJEHf7kUsVzr83/jcNYjhR3KZQNwVp2WyV20ztbEtQZiUst9Uc7HaP1Qv2rEehmUawxZMVnJ2rCnswV8AEtSq5krAL5nwX9r4XKAZv/8V4Jdb2iXChrEBPMLkMs4HvyCwA7xszolkTuoapyFXo7320syVA94n4qo7scxi+VSfBOEsJ9Bs2aDZAr+iW6WU2PBteaLmcLou2C6mE9OQl9d94yBlIJiohe0YIWmQpvAwpGA+WA8An6fzWVgk+wVQJeS01jr4vtdFcmcqfEE90KhNn4B45HSU/Vf1s6GsHeJLdHh5n6MIPgOMauQ8m01QNHldO2K8Pl+94YnbaVinmfLRH/JGIUZpNVAvHKg2QKgPgKkMgiJw7mwTBAUpwNiLuWUthn0cJoNOGUnwj6DNLs8g7mHLZ9hmr+uthDa4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p5UYyb4lQurlpn2J6oYapMoSwH+HGG8q1bytAfDayyQfzjfxcmzBaveNyQsY?=
 =?us-ascii?Q?beTFesyzh6Oer1TBgk74Cvg57IlSlRVQOs12gm9Sx7a59Z1rdTocbdkbNwdA?=
 =?us-ascii?Q?jmYWrnYzErhLLhv+2/YsPyB0W2CEE4AqTbxHCwbaYEbs3M+XyzFkcjlwfNkm?=
 =?us-ascii?Q?h73FJjh7HPGaH7E5ilrVG4YkEPDH9p7yhB+B58sP4yB/nt2Kk87IHK+O4W2/?=
 =?us-ascii?Q?SRwp05XigYGw4l3IOxwBJe2MMbHe7cKEmPhTOXdGMpD0Ni12yETdB17R9tN/?=
 =?us-ascii?Q?lyj6RDRZrq9pF8dU9gVclV8gqz9x2PdqAo4f3SASZ2ad6DYQ+rbmRAMtCwN+?=
 =?us-ascii?Q?/mPkwPUyYs0cLmtgh36deB88t7w9CE/8/vxVVSkC0SD89fZ2qVoAgWp3ZlCz?=
 =?us-ascii?Q?Fe4YqYp3wQhtOScoK909pkHC1Ek8iexd/UXQF1EhdEr/cll9P+oJwdwlw+jn?=
 =?us-ascii?Q?13K9X8wBWhXtUdhy0T338lyXGJg5UySbU73C9NfHVzL77q+vragdfZU6xai0?=
 =?us-ascii?Q?vAwvV6IGsAbH9V8A+QO27RhuJp4zMaw1mBmjGwPNou1DkP/mhoz1v3EkzB5c?=
 =?us-ascii?Q?hWK+M2jNo419ffsQBTGXMMSyy2oqfAPkDE2IZt7siltRjMvu35cUjuLxBe5h?=
 =?us-ascii?Q?H4jyfSYi9k28CAuj0RogPupCfOKPaBofyl56tv6eIITrnKyUAaJZq/JQKKYY?=
 =?us-ascii?Q?+LXMGBJyTGMncCmH0Th/DFPrsRy8S+h8NTyaP87tcj8z2UJ6A1GwoB7Ki48K?=
 =?us-ascii?Q?bCoXk0X3XuiNyeYiwPvJnmzbzR8mfmtvNOEgbzwWO95v5MbsGny36evAQcQl?=
 =?us-ascii?Q?+6/KGX7wshayEYDgFaFVo8A3r6rZz4rtldWB8312gKv4a5zPxSZCMqUeR3tv?=
 =?us-ascii?Q?HOoku7WJ99geKfsUc2iEplm0nmx+u6jTL0BZn68b9UD/A92GNhPiEOx8au24?=
 =?us-ascii?Q?bfLJdWK635Wtkj+UFJlINkAIUk+kc9Fg2rczaI+6m8nbFvLogEVfJPRvhebI?=
 =?us-ascii?Q?P98YQoLXuRa1tMiM1oE5bPQK1uWNEZ2759MJxxAPyVfUJnafYr6kS4+IRtZm?=
 =?us-ascii?Q?bt1SoctDkSvV5lC3zJ5DYkuEo2XdPgLAfkBFk4oVAszlWjmc4fPpviEPclRt?=
 =?us-ascii?Q?SEEvbx6hZjQmDzZRqtN07Ypx644uZOh7gkxVKp8cheFxZZ7LowVKoRKGl2+2?=
 =?us-ascii?Q?MTHzRXHuC5CYTBGD/E/nu1x4WZZtV1moG6BMwhf7rogILco1u4b+39tqqxc5?=
 =?us-ascii?Q?vuVKPp+yrbhXytm2lu1vPGhFGf2U5dFGY5zuEDOdoP02VQaUoY9Cw/d6h015?=
 =?us-ascii?Q?IGCLbChjvjOcb0wLNzl1vYI8yylQpvVAuWUubBV0/AOmoJCsiL1oWA9Eu8bg?=
 =?us-ascii?Q?3GilxbbHYFEthAfhRlNXWmzuVP0bTD9GB13UO5qeu96RWXI97YQE4BYmCpY0?=
 =?us-ascii?Q?wAYfhdaQ4yI/ESwl7sdXOirwrDD3jCgWv2PnJRKuqZbPTmY4NQ5Z5XW/tpqz?=
 =?us-ascii?Q?GYFh6Xaqo3+4EUEPwMd5CFAXQTC4NTIN1xPWpvD6Bv66Go7FQCqGohoUH1FT?=
 =?us-ascii?Q?gW2sCWOCLhHJQZcqyBtHVH6+Y8nlshf4dc4zEt5gmWXjLUZdCUo5Uvlsskhm?=
 =?us-ascii?Q?rGiPrMpvweAuYzq33lWuOv8CLbcm9303XZ+9tRMkAsOgl+QLXRNxfA1BzYlp?=
 =?us-ascii?Q?QmSffwNnOA1MtkBiivgQxeMfL5o3YmxeafXvBHDFAWQsWW2H7lPXrQTGtLsa?=
 =?us-ascii?Q?1zLGQZT7h/oQGgpKCXZd3sbfwgUFu2k=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd372149-d905-4adb-5b48-08df4fb5a101
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:02.0096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TzIoON64QOWap5UiYFdUe38fQ3Shp8oP7mKBWDWAzk2BRLJypN1NhxtITmLBpG1MEJIMUn0p82OeKf9FawCmdwrZ8MsY0Y2PeecDTYt0QJU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25258
Content-Type: text/plain; charset="utf-8"

The lavacli container was only built by a schedule with
LAVACLI_CONTAINER set. Also build it when a pipeline with
LAVACLI_CONTAINER set is run from the web UI, so that a changed image
can be built before it is used.

Such a pipeline only builds the container. The hidden job
.skip_for_lavacli_container holds the rule that skips the other jobs,
and every job with its own rules starts with it. This also applies to
schedules with LAVACLI_CONTAINER set: they no longer run the builds and
tests.

The shared "latest" image is only built from the default branch, and a
build with an empty LAVACLI_TAG is refused. If "latest" is requested on
another branch, the job lavacli-container-refused fails with a hint to
set LAVACLI_TAG instead of running an empty pipeline.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml             | 34 ++++++++++++++++++++++++++++++++++
 .reproducible-check-ci.yml |  2 ++
 2 files changed, 36 insertions(+)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index de7acb78..619cc44b 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -46,9 +46,17 @@ default:
     - export AWS_SECRET_ACCESS_KEY=3D$AWS_SECRET_ACCESS_KEY
     - export DISTRO_APT_PREMIRRORS=3D$DISTRO_APT_PREMIRRORS
=20
+# A pipeline with LAVACLI_CONTAINER set only builds the lavacli container,
+# see lavacli-container. Every other job starts its rules with this one.
+.skip_for_lavacli_container:
+  rules:
+    - if: $LAVACLI_CONTAINER
+      when: never
+
 .build_base:
   stage: build
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
@@ -375,6 +383,7 @@ build:qemu-amd64-secure-boot-buster:
   extends:
     - .build_base
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -426,6 +435,7 @@ build:qemu-arm-base-sid:
   extends:
     - .build_base
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -476,6 +486,7 @@ build:qemu-arm-base-forky:
   stage: test
   image: $CI_REGISTRY_IMAGE/lavacli:$LAVACLI_TAG
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
@@ -801,6 +812,7 @@ test:qemu-arm-swupdate-apply-same-image-swu:
   extends:
     - .test-cip-core
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -842,6 +854,7 @@ test:qemu-arm-IEC-sid:
   extends:
     - .test-cip-core
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -941,6 +954,7 @@ cve-checks:
   script:
     - scripts/run-cve-checks.sh
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule"'
       when: never
     - when: manual
@@ -965,4 +979,24 @@ lavacli-container:
     - buildah build -f scripts/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/la=
vacli:$LAVACLI_TAG .
     - buildah push $CI_REGISTRY_IMAGE/lavacli:$LAVACLI_TAG
   rules:
+    - if: '$LAVACLI_TAG =3D=3D null || $LAVACLI_TAG =3D=3D ""'
+      when: never
+    # The shared "latest" image is only built from the default branch
+    - if: '$LAVACLI_TAG =3D=3D "latest" && $CI_COMMIT_BRANCH !=3D $CI_DEFA=
ULT_BRANCH'
+      when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $LAVACLI_CONTAINER'
+    # Manual build: Run pipeline in the web UI with LAVACLI_CONTAINER set
+    - if: '$CI_PIPELINE_SOURCE =3D=3D "web" && $LAVACLI_CONTAINER'
+
+# lavacli-container refuses to overwrite "latest" from another branch than=
 the
+# default branch. Say so instead of running an empty pipeline.
+lavacli-container-refused:
+  stage: build
+  image: debian:trixie
+  tags:
+    - small
+  script:
+    - echo "lavacli:latest is only built on $CI_DEFAULT_BRANCH, set LAVACL=
I_TAG to build on $CI_COMMIT_REF_NAME"
+    - exit 1
+  rules:
+    - if: '$LAVACLI_CONTAINER && $LAVACLI_TAG =3D=3D "latest" && $CI_COMMI=
T_BRANCH !=3D $CI_DEFAULT_BRANCH'
diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
index 29e771ca..74cb1b13 100644
--- a/.reproducible-check-ci.yml
+++ b/.reproducible-check-ci.yml
@@ -23,6 +23,7 @@
   tags:
     - large-rootless
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule" && $REPRODUCIBLE_BUILDS
   script:
     - deploy_rb_artifacts() {
@@ -56,6 +57,7 @@
     - large
   stage: test
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule" && $REPRODUCIBLE_BUILDS
   variables:
     GIT_STRATEGY: none
--=20
2.56.0

