Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11956.1796134566564675947
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=E1RbgSyC;
 spf=pass (domain: siemens.com, ip: 52.101.72.12, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KjGJosoZAoRTN3PLMvDQm0lEbwk7NJiUnfIxjwJdlCq1cinqXuJYaCxaab1XIduURoKvTPYwP6kiE4IwYEzIMCsyoetQAgtjvZNAvF/Lrl/lIWWibNuuFzzAUY8zB6Fp6RtzGdb5IzKM6DaV9gKFV6NqgOiMZw+GZPX0+AFa40r5L0B7H+YmfvMDs+ksfq3N/jTtc4IerNLntbnTecTjJNHm+weKRSYvbFKYep7xsIZ4Uw9bwjJ2viQLJjF0STBnjhVzbsVS4WnMRVjslsjj6ysoow1wUfjHIlaSTAA7aAnx8+EJeegL3N1kOCKon+9blkUex08BPIsdDePI2pG+xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MrmUj3kqjCu/7MEZ/y1Ens7F2xzLOx/hpEJuIJzFrIA=;
 b=S8DZsBcsPqQ+3Xy4VybJldoPHXLzNDNUR2m/wd80ztVszhV/HNDSAr+GnJRaSTfTheqhLv993tNdrjVg/fwAvFK9uc+APiQsDNjEGoTcMbLZ5vVU0Sn9orYgtDjuzWMfa3NRn7pUdd01n65X6JQleAbdU1LpOzFjklXto7RJrCN4naFdauTJdKX8+Bx79TL+h1bDHYFqROzfyV/XycTxqlkNChhuHBRhLUus2lCGcxSKyP0/3SUIk2dQUmOtaY66SjnZ8ifNJbxcx1D/zN1SpiRP6bR6o7T3UGrtx/4FZlJBfhchRNUQdHOoX/DS5DETigxAymox6DItCCLoTb82UA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MrmUj3kqjCu/7MEZ/y1Ens7F2xzLOx/hpEJuIJzFrIA=;
 b=E1RbgSyCzOUsPopoDQ8Eqw0befHQ8lMKKh0aFXOACojtnPYKwAMRFdzAXGWnspb4211IwlT+N408wFCXu3RjZQzsQnWRipmCa5FaHVLFEIPNpSAyD82oFsPJyYXlfNELLcYKn9w5X1wZj9I8OnfoBWCZ4YOaQDz9L/lBb4DQYyJQ9ErvTAmKYEhAdKsfkC3NtOedr1Ac0GftBbae2qkWr0ks6njjpgLKxDZrowo3yDNrx9WRSVIu0WtEKg9mA4iJUcgyjtKeJrFJTIxj1Urk7OrLvPqS6dzmw252yn2AIACV9K5TTIUb2EPhZstgopS6okkJGdY6R6vlZEwbUh8qrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS4PR10MB5272.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:16:02 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.008; Tue, 1 Dec 2026
 14:16:00 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd compressed wic images
Date: Tue,  1 Dec 2026 15:15:43 +0100
Message-ID: <20261201141553.379881-2-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS4PR10MB5272:EE_
X-MS-Office365-Filtering-Correlation-Id: a32695c7-8f05-472c-0613-08df4fb5a002
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|55112099003|20052099010|261026135527099003|261026121527099003|56012099006|10067099003|11063799006|261021123027099003|261009223027099003|261021135927099003|261022113327099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261021133027099003|261026140227099003|261026130827099003|261021130227099003|261028144727099003|261021121427099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: RPzIzuwwL/dqdkqstCrL/qqFldi6CfNsrBAq0Z88zSXjAigayeqGBJivGLKlv0D1FEpV0AcY4nzEFfOSI8I5LwjpKXckbtuZ3KJcRL6F1vUBFseJi12Rz6jrTaak/99qf5uQJ/BNSLZReZvzb9F0g4v/adWEG0DUv0TOGwJVj1ZxYdS9tbl2fw2YmbzIoNd/FWavGG2I4QSvQD3PKu0B2a9dcfVkZ4hUdFyN0YTzIvDqaSfBQ91HdKIQmwITjYxGkPMNv90J9voi71RLOP8WtjMe7lsk1OvFp+yraCfx0HoaQWOzwbLStHwZL1qFgy8K4rDb5qBXTJGMfzTMC2kkb2gWVUOZVQV9/cxDQ+vVfzZohyvBimE5OB4kV3H4q66CkoaT3VevDpkmT/Pta2rwPAezKx+J9o7WFdXiL24RwyIAbzcfRxVHQ33LmgF0k5eCyJ1j/mpMJl5PNyxi2uj+oQAYg5BAX9zhHFbqXKJd6iTrTcnmj99n12pJ4ObFlHwGrBXBoybvJSUoIScK17L8ymZuq56JLPOIl3tU6CtJcsuQa7vUWE2mQLY8Zqr3UMsJjVgjtHAwRTuu5p5Iy15Q9MajYxkKR2Xqxjs7rjRcAsIqdABL++7EhdRQ3yt2ctFzGSC+HYApEjZ90+33ESo+qzzsjblc8ksaoyHeKnCUMkg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(55112099003)(20052099010)(261026135527099003)(261026121527099003)(56012099006)(10067099003)(11063799006)(261021123027099003)(261009223027099003)(261021135927099003)(261022113327099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021133027099003)(261026140227099003)(261026130827099003)(261021130227099003)(261028144727099003)(261021121427099003)(22082099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YUjcos1n1M9sLxg5H+0Vm30X568j9Ul0r5+f3SIxIayEAbxNJUw+wz5puj7y?=
 =?us-ascii?Q?2PeQo+SRNmMV+rruDxHV4rP/i/JuLChHTyqOwLggCPVniCNKBrHWB1unH3xE?=
 =?us-ascii?Q?djY9K7YpsLgAodpfbkGvl0jJZoyLJM9SMCGTYoG7oc/riGVsZACzwJg6CWQX?=
 =?us-ascii?Q?Hk0HuI3vMoky9MsH2yyWT35UtcuB+B4gdvdf2INRGiuQikjvbM91ZCEQe2pj?=
 =?us-ascii?Q?RvjAcDXfxz627xxUKfP2oXf+AEwcD0gfvZeQEOg6zZcLc7ue/8nWZpLrFPNW?=
 =?us-ascii?Q?GgMH9jEEERW1vmtPilGEU7nf4kuCmwssn3knIM0AeFKAqQJIsWQfeu2vadbB?=
 =?us-ascii?Q?myMwlLn75bhji0VT/WWWLtFd1RruGDaH/J/8L2N9b4V0+E//E8Fr0XFmc1M9?=
 =?us-ascii?Q?kH1edbHXyv5JEg89bab0vg+ePSCVAaSSDPBgVT5CGW/H4/IfzXnCWRYGb6eB?=
 =?us-ascii?Q?QMpnnn2TqtnzbhhUxG4e69pNMzDEdsXM7ysffvo8XJk02JZRaFFi2td4O2zy?=
 =?us-ascii?Q?AEPfTdvVHONrk65bMf5Qj0/1/ztGhICVG+K5DA+PrMulk3Xf6KiZ6kD6alwX?=
 =?us-ascii?Q?bZhkhRh6sKDDCD6Z5e8qD/vYoYTDiU72a/Y6DAvFNzTZwOA9ghpkAFnGMgV0?=
 =?us-ascii?Q?LNiYzP5nEXHZVjcVwG2WQKYR2Qyng0rxQt/PmPJa2Erczf24XTQ9ORJUbx96?=
 =?us-ascii?Q?xVC9F142hhSQ35LsX9lne2ELaqfyWlkUFvcbR/MnewaZqaIgikCjg45mB4yH?=
 =?us-ascii?Q?m5kLdIyP1DIxPlkWZC8OFdgaYsmrHZ7HnD66B8q8MDgm5CssQOL6iYPKv393?=
 =?us-ascii?Q?rfGRmVnBOjwhGYYCN98bZzWKDDACgpM6GTeMM3kcj20anIGOEhfPZPiFHIDa?=
 =?us-ascii?Q?cK9TxOLrv8yTDufJQ4xzpQ4aI1TAX2lzf9O3cdfevRSlvD2m527KTj2oO46V?=
 =?us-ascii?Q?sIgL+vUfuG7w0bevH5c/ZLomjH0wk/ZvXPsWqww2skfZk3EQlxa7uybFA8An?=
 =?us-ascii?Q?Ki5D/Yx3fML8TGcLtTDIeUx0wV3Si7hDrix2sucnyLiW+h6mr524IOZPxhkx?=
 =?us-ascii?Q?iIYnuLRbTigTpqi8QperjLphq2wYHzc6kXodVeHeCE9wG94joWZDtfIyMcvF?=
 =?us-ascii?Q?LjjRxLNPvG3GW6891fNEHVwEQQgEQ4P5HGQ8zZY+GbF0id2X7+M28zGdwIyC?=
 =?us-ascii?Q?CqWh6Ilk6mKXFIzACuoqZ4q9/t2spz4bXWchv5Uc7r9QS7sRZUF7tGg5AOL0?=
 =?us-ascii?Q?+Zf6R9HG79jKfa5YK9dTwWAwj8XIq0iybhQbIu4b08eolKeXjY5EnkEmeBfK?=
 =?us-ascii?Q?07cw8JUhgmazZfA8JJiuOGXw8kMQbKxiW0ACwoMcuVcV/QL+vbGFzQZtsYM/?=
 =?us-ascii?Q?Wi4D7R0+RwRx3BhIx28XF30XOFN3HqLHZCosJiC4Bq3dW1nBaY1BFn0F5ycE?=
 =?us-ascii?Q?XshtiqQC36oleraMgf6wOFsmPMz9J6KgfIAsdh4Stm+wM0/Q14ftZBiYIKHM?=
 =?us-ascii?Q?87LU2OqR8iZ3idzA8hkn+iBItRqgCcn69OkFrk9CZ5kaQ7saGwbeppigZfLe?=
 =?us-ascii?Q?qeD5PQbleIJqNaAoDeRx1Gen6s3flBmM6ff1a5Bkd9Ul5lKnLfw1BmpZdfYm?=
 =?us-ascii?Q?L6DLPbULL58p2MalqUOtU/2Y44qu5s1vxzka607RNJipRLhXQxHojbbvd8i1?=
 =?us-ascii?Q?OACAij7yul3q7HkJcZR3AuWDXkXdr0MV0+GC06PCipoR2CisB9zt1dt6/01X?=
 =?us-ascii?Q?4TOovi3myJjIoJLPE/qQIHOb05Rvi44=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a32695c7-8f05-472c-0613-08df4fb5a002
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:00.3665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8k8U6XFPA9lFmJUd9L5c2oOulVVvRdUgAJDnnkgDVEHrK2VoV7n41ftW6HgDR1At4p+l2tcpw8lCJzPBMEWfiJ3CxNAVgEtmI3wXXt/m6l4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5272
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25255
Content-Type: text/plain; charset="utf-8"

deploy-cip-core.sh compressed the wic images with xz -9 after the build,
and every LAVA test run decompressed the image again, which is slow.

In CI builds that deploy a wic image, Isar now also produces a .wic.zst
through the new kas/opt/deploy-zstd.yml, and the deploy step uploads it
without compressing again. Local builds are unchanged. Decompression is
about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
+0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the LAVA
templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
compression from the file extension, as it did for xz.

The reproducible build check downloads the deployed files, so it has to
change in the same commit. It compares the .wic.zst files directly and
decompresses them only if they differ. A difference in the compression
alone is not reported as not reproducible, but noted in
diffoscope_output.txt. A corrupt archive is reported there as well, and
the partitions are still compared.

The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
and *.tar.zst.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml                               |  3 ++
 .reproducible-check-ci.yml                   | 14 +++---
 kas/opt/deploy-zstd.yml                      | 19 ++++++++
 scripts/deploy-cip-core.sh                   |  9 ++--
 scripts/repro-tests.sh                       | 49 ++++++++++++++------
 scripts/submit_lava.sh                       |  2 +-
 tests/templates/IEC_template.yml             |  4 +-
 tests/templates/M-COM-x86.yml                |  2 +-
 tests/templates/secureboot_negative_test.yml |  4 +-
 tests/templates/secureboot_template.yml      |  4 +-
 tests/templates/swupdate_negative_test.yml   |  4 +-
 tests/templates/swupdate_template.yml        |  4 +-
 12 files changed, 81 insertions(+), 37 deletions(-)
 create mode 100644 kas/opt/deploy-zstd.yml

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index bf21e744..bb75e27a 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -72,6 +72,9 @@ default:
     - if [ "${security_test}" =3D "enable" ]; then base_yaml=3D"${base_yam=
l}:kas/opt/security_test.yml"; fi
     - if [ "${swupdate_version}" =3D "2022.12" ]; then base_yaml=3D"${base=
_yaml}:kas/opt/swupdate-2022.12.yaml"; fi
     - if [ "${no_kernel}" =3D "enable" ]; then base_yaml=3D"${base_yaml}:k=
as/opt/no_kernel.yml:kas/opt/targz.yml"; fi
+    - case ":${base_yaml}:" in *:kas/opt/deploy-zstd.yml:*) ;; *)
+        if [ "${deploy}" =3D "enable" ] && [ "${no_kernel}" !=3D "enable" =
]; then base_yaml=3D"${base_yaml}:kas/opt/deploy-zstd.yml"; fi;;
+      esac
     - echo "Building ${base_yaml}"
     - kas build ${base_yaml}
     - if [ "${deploy}" =3D "enable" ]; then scripts/deploy-cip-core.sh ${r=
elease} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} wic; f=
i
diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
index f8a79527..29e771ca 100644
--- a/.reproducible-check-ci.yml
+++ b/.reproducible-check-ci.yml
@@ -15,7 +15,7 @@
 .repro-build:
   variables:
     use_rt: disable
-    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.y=
ml"
+    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.y=
ml:kas/opt/deploy-zstd.yml"
     release: trixie
     # This target include base + swupdate + secureboot + security
     extension: security
@@ -64,7 +64,7 @@
     extension: security
     image_base: "cip-core-image-cip-core"
   before_script:
-    - apt update && DEBIAN_FRONTEND=3Dnoninteractive apt install -y diffos=
cope wget
+    - apt update && DEBIAN_FRONTEND=3Dnoninteractive apt install -y diffos=
cope wget zstd
   script:
     - if [ "${extension}" =3D "security" ]; then
         image_base=3D"cip-core-image-security-cip-core";
@@ -76,12 +76,12 @@
         local base_url=3D"${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/${target}/r=
b/build${build_num}";
=20
         mkdir -p "$dir";
-        wget "${base_url}/${image_base}-${release}-${target}.wic.xz";
-        xz -d ${image_base}-${release}-${target}.wic.xz && mv ${image_base=
}-${release}-${target}.wic "$dir";
+        wget "${base_url}/${image_base}-${release}-${target}.wic.zst";
+        mv ${image_base}-${release}-${target}.wic.zst "$dir";
=20
-        wget "${base_url}/${image_base}-${release}-${target}-wic-partition=
s.tar.xz";
-        tar -xJf ${image_base}-${release}-${target}-wic-partitions.tar.xz =
-C "$dir";
-        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.xz;
+        wget "${base_url}/${image_base}-${release}-${target}-wic-partition=
s.tar.zst";
+        tar -xf ${image_base}-${release}-${target}-wic-partitions.tar.zst =
-C "$dir";
+        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.zst;
=20
         if [ "${extension}" !=3D "none" ]; then
           wget "${base_url}/${image_base}-${release}-${target}.swu" && mv =
${image_base}-${release}-${target}.swu "$dir";
diff --git a/kas/opt/deploy-zstd.yml b/kas/opt/deploy-zstd.yml
new file mode 100644
index 00000000..c3fe66cc
--- /dev/null
+++ b/kas/opt/deploy-zstd.yml
@@ -0,0 +1,19 @@
+#
+# CIP Core, zstd compressed wic image for deployment
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+# Additionally create a zstd compressed wic image (.wic.zst) for deploymen=
t
+# by the CI (scripts/deploy-cip-core.sh). Not needed for local builds.
+
+header:
+  version: 23
+
+local_conf_header:
+  deploy-zstd: |
+    IMAGE_FSTYPES:append =3D " wic.zst"
diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
index fe3ffb77..dc3a222b 100755
--- a/scripts/deploy-cip-core.sh
+++ b/scripts/deploy-cip-core.sh
@@ -58,13 +58,12 @@ if [ -f "${BASE_PATH}.wic" ]; then
 	elif [ "$DEPLOY" =3D "wic-partitions" ]; then
 		# deploy individual wic partitions, helpful for RB tests
 		cd build/tmp/deploy/images/"$TARGET"
-		tar --ignore-failed-read -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "=
${BASE_FILENAME}".wic.p*
-		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitio=
ns.tar.xz" "${S3_TARGET}"
+		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.=
zst" "${BASE_FILENAME}".wic.p*
+		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitio=
ns.tar.zst" "${S3_TARGET}"
 		cd -
 	else
-		echo "Compressing $BASE_FILENAME.wic..."
-		xz -9 -k -T0 "${BASE_PATH}.wic"
-		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TA=
RGET}"
+		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
+		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_T=
ARGET}"
 		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_=
TARGET}"
=20
 		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
diff --git a/scripts/repro-tests.sh b/scripts/repro-tests.sh
index 4f30c414..cde03c35 100755
--- a/scripts/repro-tests.sh
+++ b/scripts/repro-tests.sh
@@ -112,20 +112,43 @@ if [ -f "${artifacts1}/${swu_file}" ] && [ -f "${arti=
facts2}/${swu_file}" ]; the
 fi
=20
 # compare wic files
+# The images are deployed zstd compressed. Compare the compressed files
+# first and only decompress if they differ, so that a difference in the
+# compression alone is not reported as not reproducible.
 res_wic=3D0
-image1_sha256sum=3D$(sha256sum "${artifacts1}/${IMAGE_BASE}-${RELEASE}-${T=
ARGET}.wic" | awk '{ print $1 }')
-image2_sha256sum=3D$(sha256sum "${artifacts2}/${IMAGE_BASE}-${RELEASE}-${T=
ARGET}.wic" | awk '{ print $1 }')
-if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]; then
-	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${RED}Not-Reproducible${NC}=
"
+wic_file=3D"${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.zst"
+if [ ! -f "${artifacts1}/${wic_file}" ] || [ ! -f "${artifacts2}/${wic_fil=
e}" ]; then
+	echo "${wic_file}: ${RED}missing${NC}" | tee -a diffoscope_output.txt
 	res_wic=3D1
-	echo "Running diffoscope on individual partitions..."
-	for part_num in $(seq 0 7); do
-		part_file=3D${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
-		if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_fil=
e}" ]; then
-			run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
-		fi
-	done
 else
-	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${GREEN}Reproducible${NC}" =
| tee -a diffoscope_output.txt
+	image1_sha256sum=3D$(sha256sum "${artifacts1}/${wic_file}" | awk '{ print=
 $1 }')
+	image2_sha256sum=3D$(sha256sum "${artifacts2}/${wic_file}" | awk '{ print=
 $1 }')
+	if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]; then
+		# set -e does not cover pipelines, test the archives first
+		if ! zstd -tq "${artifacts1}/${wic_file}" "${artifacts2}/${wic_file}"; t=
hen
+			# compare the partitions below, they are deployed separately
+			echo "${wic_file}: ${RED}corrupt archive${NC}" | tee -a diffoscope_outp=
ut.txt
+		else
+			image1_sha256sum=3D$(zstd -dc "${artifacts1}/${wic_file}" | sha256sum |=
 awk '{ print $1 }')
+			image2_sha256sum=3D$(zstd -dc "${artifacts2}/${wic_file}" | sha256sum |=
 awk '{ print $1 }')
+			if [ "$image1_sha256sum" =3D "$image2_sha256sum" ]; then
+				echo "${wic_file}: compressed files differ, content is identical" | \
+					tee -a diffoscope_output.txt
+			fi
+		fi
+	fi
+	if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]; then
+		echo "${wic_file}: ${RED}Not-Reproducible${NC}" | tee -a diffoscope_outp=
ut.txt
+		res_wic=3D1
+		echo "Running diffoscope on individual partitions..."
+		for part_num in $(seq 0 7); do
+			part_file=3D${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
+			if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_fi=
le}" ]; then
+				run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
+			fi
+		done
+	else
+		echo "${wic_file}: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output=
.txt
+	fi
 fi
-exit $(( res_swu || res_wic ))
\ No newline at end of file
+exit $(( res_swu || res_wic ))
diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
index 11f3a5c7..d36aed2e 100755
--- a/scripts/submit_lava.sh
+++ b/scripts/submit_lava.sh
@@ -213,7 +213,7 @@ create_job_mcom () {
 	else
 		# swupdate -d option does not work on M-COM, so .swu file is deployed to=
 downloads
 		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_de=
ploy_download.yml"
-		sed -i -e "s@flasher@downloads@g" -e "s@wic.xz@swu@g" "${job_dir}/swupda=
te_deploy_download.yml"
+		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupd=
ate_deploy_download.yml"
 		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_di=
r}/${1}_${2}.yml"
=20
 		# Remove the deploy to download yml file once it is placed in the job de=
finition
diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_templat=
e.yml
index dd02bb75..bf7279e1 100644
--- a/tests/templates/IEC_template.yml
+++ b/tests/templates/IEC_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
index 107243d0..01adee94 100644
--- a/tests/templates/M-COM-x86.yml
+++ b/tests/templates/M-COM-x86.yml
@@ -31,7 +31,7 @@ actions:
     to: flasher
     images:
       image:
-        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-c=
ore-#distribution#-x86-uefi.wic.xz
+        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-c=
ore-#distribution#-x86-uefi.wic.zst
=20
 # BOOT BLOCK
 - boot:
diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates=
/secureboot_negative_test.yml
index a8e42268..0814b868 100644
--- a/tests/templates/secureboot_negative_test.yml
+++ b/tests/templates/secureboot_negative_test.yml
@@ -37,8 +37,8 @@ actions:
       minutes: 30
     images:
       system:
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
     postprocess:
       docker:
         image: debian:bookworm
diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secu=
reboot_template.yml
index 723adb34..2a150b8f 100644
--- a/tests/templates/secureboot_template.yml
+++ b/tests/templates/secureboot_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/s=
wupdate_negative_test.yml
index 70d4d770..950368f1 100644
--- a/tests/templates/swupdate_negative_test.yml
+++ b/tests/templates/swupdate_negative_test.yml
@@ -48,8 +48,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupda=
te_template.yml
index 63b3b10c..cd1c98cb 100644
--- a/tests/templates/swupdate_template.yml
+++ b/tests/templates/swupdate_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
--=20
2.56.0

