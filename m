Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75881.1797257657343990451
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:14:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=uMJo9FTg;
 spf=pass (domain: siemens.com, ip: 52.101.72.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMCOeT058SKKELodIlNOIqNR0FBqqKcoJtWFpyz8lhcVodVpApOovXangBK9lvG/36oRxZ6zqe6wvZo5u3JbPBKjOb9noKOuyVC/yShSH0hOFUoHbF0xz0OgH75cuOJ1Qj/Am4lod8ghQk6R79SUQicbgsOql0wZ5JnsqflK0m7GafKYaaKqlN/wD6SwwsvGtrgKhtvYxeZfSpKrf7VEPQ7kUo2QOHzETI05kFYYsnA2nhLpDopvrUNECl0sDxSyFhyL3cCSW7jWPHdyrgAQtF4BunRPz6UmYYtCZqEX33/J9nDWCWvQXtUf/JRzN6XtGprQBDye6aggwt1W2nbdgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8gDcZ2NtXYsittqfYV1lJtGL/vsOSrj+cDbXR+V2WBk=;
 b=AfE2U6568l3rtTjiCZD+gaUhaSidCFbk0njluRwZogodeRWw46fqRN1Ou7UAmMw2IpnIQYs7Oj4S1Wodmog/bBsceJ0dU7v85k/okqD1oE9xdgFaSeSH6E3fhTWCyxfqGJNka66B185b49jINLqEdIPpsOvugFqY8ocuJeCrrjv2pAZJoVyMSw/tnimijWy3RWDK622pSyCFXdzuFuaQZgdbD+K8VSviR/QM46kTYMv3hwjanaxiNFwk3EdVuD4/1GSqytjMKlbawGYyA2jx88QuxMb4jwqqB36lROUMqGKRilIc0wDOnlcCszsLkNxYNiLOFEDYp+/enoSO8AQ8CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8gDcZ2NtXYsittqfYV1lJtGL/vsOSrj+cDbXR+V2WBk=;
 b=uMJo9FTgWvF0RVp3jnzJw46IXIXGjCFUKZit/OI0TfwWT1I78g6qUIoS6fHzGASaB1dV4dVUBfP1ho6/uLJ48vfXF1JNc3O8c0pW3JuK1+Mx10LhrbIrmbNsFGgXU85eKkaDTEB1xom+O5oNV5IO6yA/vxOJESbjTcBb34zfX3GI1ma49nrC/Yr1oQhzEp6BMFBvzoupdrvh7i2kZcnhs8px0iAM1fQGAClvx9NU9dKa6WYoZR10psNpVJTy3tN1KIH1YphsM8D5TZfsqtnRNKNYnjZjdIw+3iGjD3kZq29BflFJhdVX9djC14zUORro2c/VilRfP0AFQVdsQtVZ0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by GV1PR10MB6563.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:09 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:13:09 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 4/9] ci: allow building the lavacli container from a web pipeline
Date: Mon, 14 Dec 2026 15:12:41 +0100
Message-ID: <20261214141246.1443907-5-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|GV1PR10MB6563:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0f04757-34a7-456a-90ee-e040666b9f21
request-id: a1082e0f-5ec5-4bc8-5c55-08df59ec5b0c
X-MS-Office365-Filtering-Correlation-Id: a1082e0f-5ec5-4bc8-5c55-08df59ec5b0c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|55112099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: EysLDQ7TkhnCi8nVGl9xyZos7VCgYvPh2QCKBS/DxRPAf10hns7Uy/4O/ihtORMeIkqYNUUhDR/fL0DEEV8JKMDI0urubpI2vMEH1AoTsPmNnzYuQWSrD3HkSxNOcCQWRRqq9fFPEXmWQq0A5aoL3uxdI/59LaNkv+Ya3ooIIuLrUZm2C49NngGnatNRq7d8uf/44m9fAQJMp2KPmxueMHmFisFK5N5TXW3xfJ+hMZlUVbmm1EiZdlcfPysjz6MyfTuSlSj0c/IYaM6gd1nOVoPI6tImJAiJ+oy4h7N1qSCt6rqGuC965LCwg9pZ9DXTWULrRx/mL8gKgB+4Wi0+XqKwPJruvnrdinySMpJea9YVeFgSwpu8zBYKSuUxm1CWQARjoVNdQR7g7YwTA47QKYDb5bHhKqaq6S87WkCi2o4Vqq4nuBVGbkTa+oGjcBfnqs+DTDH2uOIP4K8vH22sSN2MKM/fRR02LqLYN/8ZVSHsH7Atf1h8IOJYQ7+NbyXlazY6MnC3CYwdR+/lPR/BJSUMlY8KYzgbJVrfeovASu/S36dUVCTlSF6TBuVNgO9Rn4Eik4LX+UHqJ0YBRRxPK25YyGF4MhMiGlTGnuHXKo3d0a9fQjOSBcpP/c87kpbYpQQyY7qP3QsqG8wjjM18uJOMNNd1HmIIdN9BIJxftD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0pA6uMVBfspuRnBadgfqmAKXSxTddcJvliEdra10fQquE/ZSB5h7scFwvpnq?=
 =?us-ascii?Q?TgInNkfOIVnacfVeROSGC49jcFcKwANF3o0Mn+ovQ4WyQ1clhO5EBd1FHCn/?=
 =?us-ascii?Q?hkeIBTXr9XwNrVYpE83tak2rm07paKdwh8Z19+6E4w+JWp8LBv4QQzHuxRc/?=
 =?us-ascii?Q?urdpWdnU4AjOIq1/bac34KqNepIT2QkwqTmZJCUgZUwT1L5tVLtRLEdLXrpe?=
 =?us-ascii?Q?fqF272bxq2hmiBmUsQpAz7SloNgHkroga3nH8o5gVOkrZFn6cIJExf84yEZV?=
 =?us-ascii?Q?vzFEPrSLeRqvqgZYG0LZzG5DbqQCuKkf/7pusQaKtMwlvfqD4HKPmAKxbD/9?=
 =?us-ascii?Q?evVozNvDLieEkZ6RJvXN2628p7jS8fkB2sCHyNKp/STXbfIEahflMWuK7WUL?=
 =?us-ascii?Q?OXHFjvSkQbMmYByboG0DhMzI6edmcp0INwaKQrwON6B7MXiErRR4g6lnBA/w?=
 =?us-ascii?Q?jrJ/c/IGZ9Dp4gawBbXYi6TBF2p+yJjXZWihs43/cjeLQfy97QjTqWhEXOa+?=
 =?us-ascii?Q?OVwrWmFA24mvLknX9GsU+wrBq0brs5IoJLEDedfzXrz80Q55xnm7NKfaSgEz?=
 =?us-ascii?Q?yPtD/dT3D0pWvVGhy7ChMkWlsutZgLAoJzJTTpMkS+wnUGz5lfFAFy3gN68O?=
 =?us-ascii?Q?8UhiISe3+5pCx0eQ9ZbOSiAokSbs/v9XFbRmzxrRRKVMo7oSZukkM8IM7r99?=
 =?us-ascii?Q?tZQROkfwlc4kudP+kyMT2GDeEiCoAGo4qv6nfYK+VSEZB5+FVLPq/dOILIG/?=
 =?us-ascii?Q?UOjmM8tMofJw2Wlior5ejUWae+nufngGWx8/p6NjzDKBjSqNJ0JQ+E6GIbl+?=
 =?us-ascii?Q?nihBnIvaVx0c7H0PLc+wo3jMpAp8Zkgd1lyTbIWf0mZaY+0tKcOQJX6PWtSZ?=
 =?us-ascii?Q?HvfQoHYyzq2ibDeLIFWO1r25AfX8Dm6tIxYvD5v/EaCWMCulAsCAgRIbZyCi?=
 =?us-ascii?Q?a00EfC5xUS+bm8cbd83C1JDUJTNi+cKb1xq/wVD3IX3yCO93eCHmwWjF9lhp?=
 =?us-ascii?Q?T96soFLwKIl4wqwNlZFtIjz0thsjyHbn88ZYaoKNsV3DU8JLAAGa+rl/EO7R?=
 =?us-ascii?Q?22NMiW2rwIr+Y2k3tlMpzOeX4qDhd0TsYFCwM7Zs1RG6mEVxCY2puxe+hG91?=
 =?us-ascii?Q?8bvNeaO4sZ1g1Fy6/st+oRdyb1GkIW4gM0Ukl5Pg6XmZ9RLqyUlnfz8oDGR6?=
 =?us-ascii?Q?v82jEHN2XvSCh1DT48kEouShygkE5N0fmghJSfEQMTpcI6kOuwApZ6s7KD+f?=
 =?us-ascii?Q?2fj+G8yVnuKnsPbRHBPmuMZYyqbyii75av2y1eKRH1D7VjoHlJsXophngEXY?=
 =?us-ascii?Q?5eSvFKENJGmvopml6N3Zb4dvkUct7kr7ZjBplQf9r+ZikH2O8P26wDxLzFWZ?=
 =?us-ascii?Q?hwiwkRJYUd6WOUPddKhT0zU4MfADY+DbXvM/FjysSdz8EwSD8fPEQm3lKXoa?=
 =?us-ascii?Q?24iSE5DdG/O3hxsplj5ggLBz21yWe0ptyQW1vkMCXKU0QllqqvUVccnVgfc1?=
 =?us-ascii?Q?IxtV+v7+g9eRT0T3/l5WtITt0BBwaqgaisE6srkZkqW/Z5iQ93KThJFmTcjY?=
 =?us-ascii?Q?pf3HhjkeU9zTbclLkD3tTvlM5/qGsq6T/A0ZfHDMW4KSLjDrlVLkZq/rAasX?=
 =?us-ascii?Q?8R5OEHIJtrbA3L/i4zAxzHc56Rx9DVF2HIEtsWyX5VfoE49iDMrlgMvdas8K?=
 =?us-ascii?Q?GAzDDFaXXGv8PUWE1XqyqKo4znr0t6u7gAklfIhaDlMzuwE+TdKMn0CNJiOA?=
 =?us-ascii?Q?Yez8NNIVnzIgRMrOavSJ16QvgTPMFb0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1082e0f-5ec5-4bc8-5c55-08df59ec5b0c
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:58.6019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rQY0zairKiSzxisFBgdGPbD+OBGjAgVDWu3qc4Zo1PDtypQcVHdERdKFIYUgegy8bRBetZ9fj9ZPhlH0vsNHlAbmqy+XRW+6hcl9m8g3v3k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6563
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:14:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25382
Content-Type: text/plain; charset="utf-8"

The lavacli container was only built by a schedule with
LAVACLI_CONTAINER set. Also build it when a pipeline with
LAVACLI_CONTAINER set is run from the web UI, so that a changed image
can be built before it is used.

A web pipeline only builds the container. The hidden job
.skip_for_lavacli_container holds the rule that skips the other jobs,
and every job with its own rules starts with it. Scheduled pipelines
are not affected: they build the container and still run the builds and
tests, so the scheduled runs need no extra variables.

The shared "latest" image is only built from the default branch, and a
build with an empty LAVACLI_TAG is refused. If "latest" is requested on
another branch, the job lavacli-container-refused fails with a hint to
set LAVACLI_TAG instead of running an empty pipeline.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml             | 36 ++++++++++++++++++++++++++++++++++++
 .reproducible-check-ci.yml |  2 ++
 2 files changed, 38 insertions(+)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index b560fc85..6e977d11 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -49,9 +49,19 @@ default:
     - export AWS_SECRET_ACCESS_KEY=3D$AWS_SECRET_ACCESS_KEY
     - export DISTRO_APT_PREMIRRORS=3D$DISTRO_APT_PREMIRRORS
=20
+# A pipeline started from the web UI with LAVACLI_CONTAINER set only build=
s
+# the lavacli container, see lavacli-container. Every other job starts its
+# rules with this one. Scheduled pipelines are not affected: they build th=
e
+# container and run the builds and tests with it.
+.skip_for_lavacli_container:
+  rules:
+    - if: '$CI_PIPELINE_SOURCE =3D=3D "web" && $LAVACLI_CONTAINER'
+      when: never
+
 .build_base:
   stage: build
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
@@ -375,6 +385,7 @@ build:qemu-amd64-secure-boot-buster:
   extends:
     - .build_base
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -426,6 +437,7 @@ build:qemu-arm-base-sid:
   extends:
     - .build_base
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -476,6 +488,7 @@ build:qemu-arm-base-forky:
   stage: test
   image: $LAVACLI_IMAGE:$LAVACLI_TAG
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: $CI_PIPELINE_SOURCE =3D=3D "schedule"
@@ -801,6 +814,7 @@ test:qemu-arm-swupdate-apply-same-image-swu:
   extends:
     - .test-cip-core
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -842,6 +856,7 @@ test:qemu-arm-IEC-sid:
   extends:
     - .test-cip-core
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $CI_RUN_UNSTABLE'
@@ -941,6 +956,7 @@ cve-checks:
   script:
     - scripts/run-cve-checks.sh
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule"'
       when: never
     - when: manual
@@ -965,4 +981,24 @@ lavacli-container:
     - buildah build -f scripts/Dockerfile.lavacli -t $LAVACLI_IMAGE:$LAVAC=
LI_TAG .
     - buildah push $LAVACLI_IMAGE:$LAVACLI_TAG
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
index 10452ccb..d14dc2ec 100644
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

