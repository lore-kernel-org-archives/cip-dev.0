Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52076.1797867284320972044
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=CHhQjETS;
 spf=pass (domain: siemens.com, ip: 52.101.83.48, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r7GxxP6fEGyCWPepLA5nAhTjbqJgRhTvvZIWSh8Zh7Lx1hijmuU2Mk2GeddU65M40RbGmAJCM45FgDRF9+1+Oq5HslHlGwwPatlQMQslcsZRKb6w42/0xGNkNTiZzA3RC5NjcU1orgQ6lYOAilbyMsOp+mhTiWFDeulK4IGOuWWmQsS8n1L8Bbe/7WOLWIxJ0bW4i+2RxFXWqMvEVSXumybXYd6eg0hatwQrimtbcEuBveDHvCdPK/dV1Anky8MxX2ziXhMh9fe+Tzfbls1zRb6ATFiYjkce6vFXGAI5r/4mgcpj4916LKaQP5Kj9xOrSgk41gzry2i++ZY9uSuIrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sXyvLFbTpZlTC3GlG7eBq9xL72BBn0TQ/qlFxjV5Ju8=;
 b=I9ETNknWMKWOdww/P7cUkiHP/epXHH9cXe/7j/wK+bcQsrH+4pMvCJM8FeZ5QL7BVfDxzpy6mBGf6sxJNNu8TAXSjNjNpmo9f5OdlbEqdtJi/XZi3XvA0hv+6opXPSvJdL5Ant0HTIOV2CYUmvraxOsbF4JjqaioJaGGipYFcfmT+RI1pW6DF+4QlVS7jBoU9l4Pvt9hB1p9f/MB+agAAOj0TeHABIh1rz6RoqHU+bAeOVb/gep35LRHFnEgihJbqNT8ZFjmTP8hcBr9UWndDfVPqHdKkdr0qidUm7S9IUyGkQX2Jon7Y9n7zA10UTedQj3wWpKESjl1lSMvhEwHhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sXyvLFbTpZlTC3GlG7eBq9xL72BBn0TQ/qlFxjV5Ju8=;
 b=CHhQjETS2h8nxcRVebz6efx7ZJF5WUseRqHpvPBfmBd37xXNPhftjoVKQ6cNBFt0tKAWO1XkocHEP/onEhI2N+DkOqz3Af/dEow1noqxqUlqKgnZHJsfTYXUjX1MuazvvzRSxyhgq93/vHPBhNQjuqu2XyPZ5S89peMWgVqRGtUh4++j5DTg3J3agNvAe3vpJePSM/JsoekJsd5fJuKkpfmdNfdxCBq/AqTJuiClqlLigbM+it4AfSLtjMpnJlvrgwsdqXcTJt0cZW8EmDTnTNH5YhakHvqLFT0vfZygd6neIAVnUOoKxOcw5f6rs5bqJM4KkqMsWTmLNA8/YHPhQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS2PR10MB7132.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:40 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:39 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 3/7] ci: allow building the lavacli container from a web pipeline
Date: Mon, 21 Dec 2026 16:34:27 +0100
Message-ID: <20261221153431.905532-4-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS2PR10MB7132:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0c716074-042a-4e78-835a-87d14d9f9939
request-id: 7f8063bf-e22d-4519-5889-08df5f77ed56
X-MS-Office365-Filtering-Correlation-Id: 7f8063bf-e22d-4519-5889-08df5f77ed56
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|55112099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261022115727099003|261026140227099003|261022075727099003|261102130727099003|261009223027099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: YivJLF1aWZud14bzhQq+OmY09M+zcUiy0zkNPkzTFVUhdpbB8vYD7iU34SHIIh1lxhNrGodgmohTb3FsWQbdcdVuUKwdLrWU0pyGQAOm1g/J+WcWwvb8H4m22p61n325yCam5mrtlxWVbN68Cr/WbVZk+Z4r7uuzw67gp2wjCJzm79ss4VoEIqRc+RIkwcZPo5I5j1PLLkzqiSfWk2ULgHLHYWAMtoOdlI55fhMuUiDfAXPFb7KnXbvhh/uMEaPgfEeV7xZQ7ulIIf1AB4yvfTyM/cIMvB5itYFXIDuGcJO/oVeFUrx9XKEXY1xeaP2b0abzjtJBwNoYelo4F73RKS5h8/ZyShSvLlpXnq2UwQL8KMCbQPQL1uFjQklm4b28qdAZYlMlUY2fqOmydVzOHFTEj6jiDwPEeJDOhPPH7xAiV7g13mRMAvEe1gJex2aYN4/T6y0yZjnUmaVrRKNyJzvK5K9ZbtqU87FLSwjbJ73Uq5kU/mpW9eKuU7QJzUTsSTTckiiiF5aSmUmX+N1qCdTl8Xeg7lpqi4C56GYDNgaEXniMj68fkUBNuhqaVslTkpONJEBhtKsoPbfs52bZw+hSk8jCc9M3iDaf+u1I45pwd/ohSV+UXvCfgPk2g9dLx9EuWPvvuTd415KmDihv8fSF+YfPf/BBnzcQEns8V40=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022075727099003)(261102130727099003)(261009223027099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WvHBkAjIrO+/0Y4ZxuYVKFWGNrqyS6eR+1UCmskNJZudORa8khWUY9lmuMfx?=
 =?us-ascii?Q?VZGof4sNuUtBdJyUPwuYKoo5KtdNWcpSXlVGmxlT0JzuWmY2IDLnlsHipN+a?=
 =?us-ascii?Q?2YPkLOkaBVktKbiQoXuq6LKrFe2hLyiDbXJdJLJk95yaxVMEXKG3XNNfeA+R?=
 =?us-ascii?Q?o8/lBuAMpSz+5qGDPVBk66H6L6yYur/NqyfwSEkzB1tTEs5oK6HtvKxs6Yp0?=
 =?us-ascii?Q?jdHcIzVCW4rdFmRnkq1Ve4kTQyyBqhzHgr9rTOsGMrwxnnmDtqo8y9Fr/gDl?=
 =?us-ascii?Q?ahBWmgbI2d67hzhLWh4DtNllMX3604FvT/yVfEvp380Yw4c0z8hjqmbLZ245?=
 =?us-ascii?Q?RyAv62guLNS02z3sFuHtpINxuBAmWkrHGd7UONPUm7JHXGwGzhy2vRwBN0b3?=
 =?us-ascii?Q?B3dG4psHgux1b7i/52wwxh28h/TC7e4mWSER3QGAQl1rCQN2tJBZ0yfYZ7Ti?=
 =?us-ascii?Q?LgRrQicNRBRY3Yhnezm6CKR6u0jy7IgCK7dKk184VNsNx0pe03Ob2UdP/fMV?=
 =?us-ascii?Q?xBowHOOfGa3tAjPyENdKVYMGioTLKYt2TBaNKG2ZCLwT9TNBnRnr6gHLGxCR?=
 =?us-ascii?Q?98cL7gyjLJhMeqQWoZ8G3qblvIcFkRHMmEF3Xd2IhsE+jqUdHASTckHWUD9t?=
 =?us-ascii?Q?OSKRgWk3W29jhuvFAz0C2954XjYIqUOTHEdcqHe6mQcoGM10i2kmANEvLOVE?=
 =?us-ascii?Q?G0ezpF4IAiDUcYDJaTYMh9iz5AuJ0lrcobvx/cVp9T1Q3W7JpzbTqnj4+pry?=
 =?us-ascii?Q?nTuDZxQmpMHGSq5bw8QzfZY8ckboRBpWyERbSOyPgjmcWDCB4j3JN3f5IEla?=
 =?us-ascii?Q?Gc9DXr+rj9/Y1x6QvOua8vpi0oN6Ze4Gb907aO3LuelXs9dWR6lDrq94QeOV?=
 =?us-ascii?Q?O4x+WqXwa9bJ5zhsTXYbxu86QG5YegLeJS0H8LGPCItjGNIHufVaN0NN740j?=
 =?us-ascii?Q?kXaTFfae492wz1kd5uSXxTy0aAbAc4DgyJZ0Qm7psghhE0PdvILbv1ZXW7D3?=
 =?us-ascii?Q?2mJVbXHvx7KTod8d0g8awJiLwmSrRLQpCYxUqqegQQ/vcb+grhsj1nV9Hhqu?=
 =?us-ascii?Q?voInCB5bt95LKMktjaGxdfY68757tZVHCyEyqNFMXuYhyrifZVSqGZqyDABX?=
 =?us-ascii?Q?Hry3FGsaKVN58t/g5qOsPMd1d2NyCjzMBMy0lXMZi/Js0g//j9vI0DJVfeBI?=
 =?us-ascii?Q?dJd4qudGFH2d1qJUd1zOcW5ELdrrZUcB7wtITuaNAlLZ/PRjqLGsILB1xCFv?=
 =?us-ascii?Q?hlMxZpuSAz2cgzUI/aYGGq5kR30CdRa9KV/FsTyeGLdwgzuVqJZuwvjso2uX?=
 =?us-ascii?Q?UHZhgaLQRAhmh5UWwUXHBzhPA2fw7q8Gv7E29ZS7cjakLbePYI/WSD+TYt30?=
 =?us-ascii?Q?7NsZ9QOsko0EfBGd31oYDzq2xKU4B9eqRWim+ncaIgpn8guokDeYcglyZL3n?=
 =?us-ascii?Q?0qqIqvEpJbObdqAg7WLsbG+a3Ot58M7d8K0LlEdy88ClkuOAprxY9grpZPWx?=
 =?us-ascii?Q?SyPHBCjsZI8iivfV3WiiNF2Nlb9ETDTdo+SXdkxQRDaii1/jZKWP0adX+FNS?=
 =?us-ascii?Q?a/SL/firoYJkNwEcvA1qDNlAE2kFYjUiY0b6cC1VoUN1/e7QGhZbHFqhbjBA?=
 =?us-ascii?Q?iibaaE1FGAt+OEV5gs8VX8r22zCYTwSq4hq2xzqDPcgDLkV/nYMKp8Y5pilN?=
 =?us-ascii?Q?WaUuqOqVBKpWF/lhbNOLFTMxfM7+o2S5TLxqpddNDR+T+21GsK8N5Q0lVQwE?=
 =?us-ascii?Q?fA7O1uYZWi6GQCFUoEn6gdfsZRKOnjo=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f8063bf-e22d-4519-5889-08df5f77ed56
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:39.8868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8YHJ54VJEwd/cPZOqTFXT7KYkNCNIfHvIkCoB+uFGfv38zuqYBwHzhZldBcePxetsRI+7s4DubHnhp5saV88c1o4wgkREJZ4izzEVjj+rxE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7132
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25456
Content-Type: text/plain; charset="utf-8"

The lavacli container was only built by a schedule with
LAVACLI_CONTAINER set. Also build it when a pipeline with
LAVACLI_CONTAINER set is run from the web UI, so that a changed image
can be built before it is used.

A web pipeline only builds the container. The hidden job
.skip_for_lavacli_container holds the rule that skips the other jobs.
It is part of .skip_rules and of the rules of cve-checks. Scheduled
pipelines are not affected: they build the container and still run the
builds and tests, so the scheduled runs need no extra variables.

The shared "latest" image is only built from the default branch, and a
build with an empty LAVACLI_TAG is refused. If "latest" is requested on
another branch, the job lavacli-container-refused fails with a hint to
set LAVACLI_TAG instead of running an empty pipeline.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 229cb652..85feecdb 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -49,8 +49,15 @@ default:
     - export AWS_SECRET_ACCESS_KEY=3D$AWS_SECRET_ACCESS_KEY
     - export DISTRO_APT_PREMIRRORS=3D$DISTRO_APT_PREMIRRORS
=20
+# Web pipelines with LAVACLI_CONTAINER set only build the lavacli containe=
r
+.skip_for_lavacli_container:
+  rules:
+    - if: '$CI_PIPELINE_SOURCE =3D=3D "web" && $LAVACLI_CONTAINER'
+      when: never
+
 .skip_rules:
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: $CI_COMMIT_TAG
       when: never
=20
@@ -935,6 +942,7 @@ cve-checks:
   script:
     - scripts/run-cve-checks.sh
   rules:
+    - !reference [.skip_for_lavacli_container, rules]
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule"'
       when: never
     - when: manual
@@ -959,4 +967,23 @@ lavacli-container:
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
+# Warn loudly when the requested container is not built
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
--=20
2.56.1

