Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98084.1797334914957979217
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 03:41:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=nQAsDiwI;
 spf=pass (domain: siemens.com, ip: 52.101.66.13, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AgjMJiXt0WKjRoQqS4KB+ph5lCOdDahaAUPY1sYLJiZZD8Vg7+PlqJwbR5f38ZKoKmG4KtBzN6vWlENS4tjO7EWlokxw5mb6Z4EmEE9C1ocB/0h4d2pS2Ij5niAawXnKdYLLOVhl0Pr102o04dXJuJm8SXCWJ23YqBhA6I+2QymBqM44JzRAJekyil7U8KT6ZRxRg+5fy+wljwjUj/1ezTQWHcKzq52ecbliNSy9VBe38RLBqFZ2nQhM7qMVe898SPHTMVPSZO++R24ANbEmT2LomEPhopSS0hnbmBBU+v65qcab7HYCicmvZJdAONxcXBXQKQ+5eH09qZj05BJGhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/OW+qKKPsoiKgl5qMktUDJGiZs0On4zLSfIlL+hWK7g=;
 b=sPuKIhG70jtSi37Up7oErmJQnGNgZ+EWJGPYkALE/Ze5KYYE/r2b5k8BpBgIAFRJ5RUnKwSj+p+vW5NN+aHyxFLcgxJ4G+0FDlDFVH4blbRlHDR9r6zLRE2NxMMLaeTVXuZpUgVqmViyjCUCxlaTWsJim9/xJ0CXdbrEVWIEAmGaO+Xjtbn2cMHQkGfiAJuyQlAiDeW5KHVUt6GBOpA2unbV+8KiiBIGHONHLWG/+P+B6/+gGA32RdeLhu0xgHGe+miKnLmTcqXYi5QPZbWDXaxZIW3xFtX4viM0AL7PRn1nx8gUj2xPALBkYNWnpmnWHHSCI0ncq3dbxTCOyuJ2HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/OW+qKKPsoiKgl5qMktUDJGiZs0On4zLSfIlL+hWK7g=;
 b=nQAsDiwI/ebNUxMB2n57sGxkx1fdWADNB1FcPWvdYXccoCxgtbvBA95Xpv4zzc5ty4qPlD2K3ufivfIF1ZHPwGSCmNF2Fr1gJrPJGvGhEyeQhH9DYpc0dq+7W2VTP0gSFTu8vJ1msuxO3gaeIP8crp7ik0XRV23J5vv83S8DfmomjmdL+hxU/9UPmyFxnGgMozlEmpVH1RHFuo5adlzKfsSLxGH7E4SH637zQzOKadC5rJ1K40fL576G5mk3aaSv7Uf/B4nqszNqLxaaGx19r4kydNPeF35+3wIpjmNVjvK8IFOMhbWos6zwOGvEZSIN17DzlvGGxZtwDVR4ByRQJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by DB9PR10MB8264.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 11:41:47 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:41:47 +0000
From: Christoph Steiger <christoph.steiger@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	asmadeus@codewreck.org,
	felix.moessbauer@siemens.com,
	quirin.gylstorff@siemens.com,
	Christoph Steiger <christoph.steiger@siemens.com>
Subject: [RFC PATCH 1/4] Add kernel SBOM support in isar
Date: Tue, 15 Dec 2026 12:41:27 +0100
Message-ID: <20261215114130.455776-2-christoph.steiger@siemens.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215114130.455776-1-christoph.steiger@siemens.com>
References: <20261215114130.455776-1-christoph.steiger@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0383.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::6) To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|DB9PR10MB8264:EE_
X-MS-PublicTrafficType: Email
client-request-id: bfaecc62-a3f5-4f6f-b844-8a069c63814e
request-id: b651920f-70a2-4d76-e672-08df5aa06688
X-MS-Office365-Filtering-Correlation-Id: b651920f-70a2-4d76-e672-08df5aa06688
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261021130227099003|261021133027099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261026135527099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261026130827099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: FcuFhsScNDc9uQ8Plbb+mO+G3aPZE+Tv3UJJDpokx7mcDdtVYokUwTEF5LWQvL2Vh62OwF5uJl4tHPghjwBZS1z4TxbEBgoQS21k5yYqvTfbefkkA2u8X5UeJ9zROx6MF3wGgCEh7cgoxPnNUNsGm4ckQDjY5N10/ZGDx8f+1ZK7OMJiRErfG9VTE0t40hV8nlee9FSMtz+IlgtmEJMkak5+s4wKvGRdU7nS867hzGJV1U1/uPpNijQjkS1CcxehTUncDfaLJn4uEBvm7+D8TAbH3o8tksJ34scdhT4C2qtWYnRF7YghT9briHM0T4q1wVpukcb/Zjv74y2NHePOOiP2uAVEg1rrPj7PeZRzXzaSHCVzaQTlCSsF/dYvbYuQ+f1E8bfz9LMpF+tlz227skaifalqqfhPGIV1mS6RYgwRvZdkKvJLO3EtBDpghaaljBMh8mE9iPf+i3KsS++rl0t+IbLFJT9roTVlN3Np9eJsOlJ+1xU57K7lBe+Pt3WCw92Y2MI2p3i++AuFe5PPZDZbCHA62mROcdHifZFzrcHcpXg3whuGjDyMMVeK/Ruihv4U1FKxSpcSn8wx5hfbAVztBE5nyARMSNol3UbSgD7hE/xfYMqR6Do+aAugmasx
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021130227099003)(261021133027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026135527099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026130827099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2ItFlM9RGC1wLEO4xqXKnLx8yNhaoo7BslNdB1HYHhSzNTyp7EyVnMWhST2t?=
 =?us-ascii?Q?xHt66IotZbIB0Ck1rVkkY/WTBeG5r397nGq1adWbpjvoRclfIjkiqmYQKjZa?=
 =?us-ascii?Q?ogEydFGEL59z/G3OZSbOHd1p/yGBBs6MUgBAFEsJKgW67sO/Vo544Tgg7Go6?=
 =?us-ascii?Q?WuaFuCdHvHi6E6AZ2qUwZSIVYNMH4sO2ltTmA/zD1RnjggsoNnSrh+8uQNB5?=
 =?us-ascii?Q?GpQxuksnmJ3zd2wqQ9OucRF6qzLW463wE8sQcm3pvciGne1MhEc1LuJAMSew?=
 =?us-ascii?Q?sn58aPTBtwzrbJa5MbiU5tROTb2C/Y3lPttKHLPjVnXlxtYXGd7y7sRPAnZt?=
 =?us-ascii?Q?vWL2NajMd7mAiek38DivUf1PcXs8hdcID56NXe4Noh6NRCOoVxXQU1FMFpAd?=
 =?us-ascii?Q?wDV+I/GqCGY72HrFYgF6ndEgrlQ90b8ecmoKym2/l8yLmb/XJcl6h20KhoAU?=
 =?us-ascii?Q?k9ZcMGoOuHUKPu80WdZ3aIsTtTQ8zPG4AQ4PticLzovWseXcs+exPjlX8WLN?=
 =?us-ascii?Q?2LROXmgCPC7NWp+ogpX701E74oHIYXOPnGfP8q+9vYBkFVE0/dLNiC9Y6ePt?=
 =?us-ascii?Q?8xc4ogPP+adaJUV5u41CmbPiEHHUPXGIIyvLpJfGqYXDZB3Cb5gfHJhDcQl+?=
 =?us-ascii?Q?CGaajm3+UY647eQxpW9oM0AvT20Co72A+vSgclElxUq69d4otE3PF5EceG+3?=
 =?us-ascii?Q?BB/cKEGiYca+9R3kkgRvXSH3GjUdlvoCXOE8rLWabcGOLFH0L1OC66p76+ya?=
 =?us-ascii?Q?4GS6hWaaYx0Z8s2YRB0QCrNSO40K96dktbnASk7VvqPEpGYQrmGuQAI9yURZ?=
 =?us-ascii?Q?P/CbCgoZ75rHvHapdW/HO9OP5rx8b2upMgISe9+1nvvzjy0LeKRJhWgcJ+Ah?=
 =?us-ascii?Q?j3u8HkkxyxLif4dDTdd/65eggHBxRqcB7C87NAWcsPbPYXfpuCqjAVhRV+Rc?=
 =?us-ascii?Q?8/M0ZzT3fObJR4kFfnkzT28d6gJV5uqpQslueBF1dfASkba9AkQ95GttVzVn?=
 =?us-ascii?Q?givWaFAlTwuwjhI1RlpQztjvzncNKfCQ+GDpYTDcVYJUFolJ48iAksxx4ynF?=
 =?us-ascii?Q?dyvQQZnl6mbwHxp6K4QF1YaJu9jfRwieSEKuoVQmdF34Q9v+iWL1CH7KQvn9?=
 =?us-ascii?Q?B9xNdhLxAO067pB6OPuwObyAY6AGQYQAGxhEkOKB1u8GyWP1DWH0Eua3ML76?=
 =?us-ascii?Q?lDVTVGaOQAZLUaGYAr7rxylhWlQk5llcAZqRfa/GP8CWp8k/eCaKbTyOyguy?=
 =?us-ascii?Q?uSI+Ad2VpuX4ViUiJ4iiqD2ZzqyfZw+u7+f27g/lcBWreAfCNOCEq00fTp7D?=
 =?us-ascii?Q?mXKyk8tErtyjM6ZadE3fcgrmqlIvE7idT4DlociYAKk/1Ra65AWyuSFpGmCE?=
 =?us-ascii?Q?tAsYy5h4x2Htp06BnEq6eJX00zAMferptVlxVjHlFwSL9bAhDEm26cz7Q+pF?=
 =?us-ascii?Q?P07cUnmHYEs60panbpXQf8EM90XLpSxuLEhsXAoZ9TEJKqiO+PSi9HRfVpbh?=
 =?us-ascii?Q?nIqplNo68nzh4PA9QOJ+UYwoyW8HQlbP0USEjglL679LbCwQvrWVDaL/1aUX?=
 =?us-ascii?Q?dnC/lcme+evH7P1vW9UDYJmi5ofCbE7z7ZU4ew+3COcITaVyMiE9s+yTJpHH?=
 =?us-ascii?Q?vgOYabT38bP/846Yrx/i3qX/mU4pEO0I1peYmsiQghaJoLitt/UDHgtfe+/x?=
 =?us-ascii?Q?WZPG0YaLDTMrUE/D16tWhCEoZXd0SD4eLUxX6WhCLM5UhzTzwaz7MO32TWFC?=
 =?us-ascii?Q?sDKeanLinsthIZ9m5H3uVDoprjofCR0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b651920f-70a2-4d76-e672-08df5aa06688
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:41:47.2635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1LD+TZyzz4I8Va/5iGF5XcPYFuwQSXnfrPHARiuqye0EMd388T6t8tdSvAbY3Iye/KHKf24xTqRnu5A7zrWsbAXONkJMm6jJl/GpnbLy3uY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB8264
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 11:41:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25404
Content-Type: text/plain; charset="utf-8"

Bump isar and include the current patch for kernel SBOM support. The
patch can be dropped once the patch lands in isar.

Signed-off-by: Christoph Steiger <christoph.steiger@siemens.com>
---
 kas-cip.yml                                   |   6 +-
 ...-kernel-add-support-for-kernel-SBOMs.patch | 190 ++++++++++++++++++
 2 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 patches/isar/0001-kernel-add-support-for-kernel-SBOMs.p=
atch

diff --git a/kas-cip.yml b/kas-cip.yml
index 13251a7..d9c351b 100644
--- a/kas-cip.yml
+++ b/kas-cip.yml
@@ -22,7 +22,11 @@ repos:
=20
   isar:
     url: https://github.com/ilbers/isar.git
-    commit: bbb81cd0eec51f224123efedcd7cd7c9f610a7e7
+    commit: cc35b5d922c7fd9b100b210461492322398038df
+    patches:
+      0001-kernel-add-support-for-kernel-SBOMs.patch:
+        repo: cip-core
+        path: patches/isar/0001-kernel-add-support-for-kernel-SBOMs.patch
     layers:
       meta:
=20
diff --git a/patches/isar/0001-kernel-add-support-for-kernel-SBOMs.patch b/=
patches/isar/0001-kernel-add-support-for-kernel-SBOMs.patch
new file mode 100644
index 0000000..468b513
--- /dev/null
+++ b/patches/isar/0001-kernel-add-support-for-kernel-SBOMs.patch
@@ -0,0 +1,190 @@
+From f36997a5e945205006e6e271ca526729895538e0 Mon Sep 17 00:00:00 2001
+From: Christoph Steiger <christoph.steiger@siemens.com>
+Date: Fri, 27 Nov 2026 11:18:22 +0100
+Subject: [PATCH 1/1] kernel: add support for kernel SBOMs
+
+The kernel supports generating SPDX3 SBOMs [1]. These SBOMs are useful
+for triaging vulnerabilities, among other things.
+
+If the kernel supports SBOMs provide a `linux-sboms` package. The
+package is automatically built, but not installed automatically to the
+rootfs. Actual SBOMs are always deployed to the image deploy directory
+during a kernel build.
+
+Kernels can be marked to support SBOMs with the newly introduced
+`KERNEL_SBOM_SUPPORT` variable, which defaults to not supported.
+
+[1] https://docs.kernel.org/tools/sbom/sbom.html
+
+Signed-off-by: Christoph Steiger <christoph.steiger@siemens.com>
+---
+ doc/custom_kernel.md                          |  2 ++
+ meta/classes-recipe/linux-kernel.bbclass      | 29 +++++++++++++++++++
+ .../linux/files/debian/control.tmpl           |  6 ++++
+ .../linux/files/debian/isar/build.tmpl        |  6 +++-
+ .../linux/files/debian/isar/common.tmpl       |  2 ++
+ .../linux/files/debian/isar/install.tmpl      | 14 +++++++++
+ 6 files changed, 58 insertions(+), 1 deletion(-)
+
+diff --git a/doc/custom_kernel.md b/doc/custom_kernel.md
+index ce5f1bf7..223113b6 100644
+--- a/doc/custom_kernel.md
++++ b/doc/custom_kernel.md
+@@ -68,6 +68,8 @@ The linux-custom recipe provides support for:
+=20
+  14. Support `devshell` (kernel configuration shall be applied)
+=20
++ 15. Produce a `linux-sboms` package with kernel SBOMs
++
+ ## Future
+=20
+ In the future, the recipe may be extended to:
+diff --git a/meta/classes-recipe/linux-kernel.bbclass b/meta/classes-recip=
e/linux-kernel.bbclass
+index ac587b17..97a2ecf0 100644
+--- a/meta/classes-recipe/linux-kernel.bbclass
++++ b/meta/classes-recipe/linux-kernel.bbclass
+@@ -45,6 +45,8 @@ KERNEL_LIBC_DEV_ARCH_ALL:ubuntu =3D "0"
+=20
+ KERNEL_LIBC_DEV_DEPLOY ?=3D "0"
+=20
++KERNEL_SBOM_SUPPORT ?=3D "0"
++
+ # Settings that may be changed on a per distro, machine or layer basis
+ # --------------------------------------------------------------------
+=20
+@@ -197,6 +199,9 @@ RECIPE_PROVIDES =3D " \
+     ${BPN}-pseudo-native \
+ "
+=20
++# Provide the sbom package if the kernel supports it
++RECIPE_PROVIDES:append =3D "${@ 'linux-sboms-${KERNEL_NAME_PROVIDED}' if =
bb.utils.to_boolean(d.getVar('KERNEL_SBOM_SUPPORT')) else ''}"
++
+ # Provide linux-libc-dev packages unless nolibcdev profile used
+ OVERRIDES:append =3D ":${@ bb.utils.contains('DEB_BUILD_PROFILES', 'pkg.{=
}.nolibcdev'.format(d.getVar('BPN')), '', 'libcdev', d)}"
+=20
+@@ -272,6 +277,9 @@ def get_additional_build_profiles(d):
+         profiles +=3D ' pkg.{}.nolibcdev'.format(d.getVar('BPN'))
+     elif bb.utils.to_boolean(d.getVar('KERNEL_LIBC_DEV_ARCH_ALL')):
+         profiles +=3D ' pkg.{}.libcdev-arch-all'.format(d.getVar('BPN'))
++
++    if bb.utils.to_boolean(d.getVar('KERNEL_SBOM_SUPPORT')):
++        profiles +=3D ' pkg.{}.sbom'.format(d.getVar('BPN'))
+     return profiles
+=20
+ KERNEL_LIBC_DEV_ARCH =3D "${@ bb.utils.contains('DEB_BUILD_PROFILES', 'pk=
g.{}.libcdev-arch-all'.format(d.getVar('BPN')), 'all\nMulti-Arch: foreign',=
 'any', d) }"
+@@ -377,3 +385,24 @@ do_dpkg_source:prepend() {
+ 	dpkg_configure_kernel
+ 	get_localversion_auto
+ }
++
++SSTATETASKS +=3D "do_deploy_sboms"
++DEPLOY_DIR_SBOMS =3D "${DEPLOYDIR}/sboms"
++do_deploy_sboms[cleandirs] +=3D "${DEPLOY_DIR_SBOMS}"
++do_deploy_sboms[sstate-inputdirs] =3D "${DEPLOY_DIR_SBOMS}"
++do_deploy_sboms[sstate-outputdirs] =3D "${DEPLOY_DIR_IMAGE}"
++do_deploy_sboms() {
++        dpkg --fsys-tarfile ${DEPLOYDIR}/linux-sboms-${KERNEL_NAME_PROVID=
ED}_*.deb | tar -xvf - -C ${DEPLOY_DIR_SBOMS} --strip-components=3D4 \
++        ./usr/share/linux-sboms-${KERNEL_NAME_PROVIDED}/sbom-build.spdx.j=
son \
++        ./usr/share/linux-sboms-${KERNEL_NAME_PROVIDED}/sbom-output.spdx.=
json \
++        ./usr/share/linux-sboms-${KERNEL_NAME_PROVIDED}/sbom-source.spdx.=
json
++        install -m 644 ${DEPLOY_DIR_SBOMS}/sbom-build.spdx.json ${DEPLOY_=
DIR_SBOMS}/linux-${KERNEL_NAME_PROVIDED}-${PV}-sbom-build.spdx.json
++        install -m 644 ${DEPLOY_DIR_SBOMS}/sbom-output.spdx.json ${DEPLOY=
_DIR_SBOMS}/linux-${KERNEL_NAME_PROVIDED}-${PV}-sbom-output.spdx.json
++        install -m 644 ${DEPLOY_DIR_SBOMS}/sbom-source.spdx.json ${DEPLOY=
_DIR_SBOMS}/linux-${KERNEL_NAME_PROVIDED}-${PV}-sbom-source.spdx.json
++        rm ${DEPLOY_DIR_SBOMS}/sbom-build.spdx.json ${DEPLOY_DIR_SBOMS}/s=
bom-output.spdx.json ${DEPLOY_DIR_SBOMS}/sbom-source.spdx.json
++}
++
++python() {
++    if bb.utils.to_boolean(d.getVar("KERNEL_SBOM_SUPPORT")):
++        bb.build.addtask('do_deploy_sboms', 'do_deploy_deb', 'do_dpkg_bui=
ld', d)
++}
+diff --git a/meta/recipes-kernel/linux/files/debian/control.tmpl b/meta/re=
cipes-kernel/linux/files/debian/control.tmpl
+index 77c4048b..e8e0c3b4 100644
+--- a/meta/recipes-kernel/linux/files/debian/control.tmpl
++++ b/meta/recipes-kernel/linux/files/debian/control.tmpl
+@@ -69,3 +69,9 @@ Conflicts: linux-kbuild-${KERNEL_NAME_PROVIDED}
+ Description: ${KERNEL_NAME_PROVIDED} Linux kbuild scripts and tools for @=
KR@
+  This package provides kernel kbuild scripts and tools for @KR@
+  This is useful for people who need to build external modules
++
++Package: linux-sboms-${KERNEL_NAME_PROVIDED}
++Build-Profiles: <pkg.${BPN}.sbom>
++Architecture: all
++Description: ${KERNEL_NAME_PROVIDED} Linux kernel SBOMs for @KR@
++ This package provides the kernel SBOMs for @KR@
+diff --git a/meta/recipes-kernel/linux/files/debian/isar/build.tmpl b/meta=
/recipes-kernel/linux/files/debian/isar/build.tmpl
+index b4c105c1..79226d45 100644
+--- a/meta/recipes-kernel/linux/files/debian/isar/build.tmpl
++++ b/meta/recipes-kernel/linux/files/debian/isar/build.tmpl
+@@ -17,12 +17,16 @@ do_build() {
+     # (use defaults for options that were not specified)
+     ${MAKE} O=3D${KERNEL_BUILD_DIR} olddefconfig prepare
+=20
++    if echo "${DEB_BUILD_PROFILES}" | grep -q "sbom"; then
++        SBOM_TARGET=3D"sbom"
++    fi
++
+     # Transfer effective kernel version into control file and scripts
+     KR=3D$(${MAKE} O=3D${KERNEL_BUILD_DIR} -s --no-print-directory kernel=
release)
+     sed -i "s/@KR@/${KR}/g" ${S}/debian/control ${S}/debian/linux-image-$=
{KERNEL_NAME_PROVIDED}.*
+=20
+     if echo "${DEB_BUILD_PROFILES}" | grep -q "kernel"; then # Build kern=
el scripts and tools
+-        ${MAKE} O=3D${KERNEL_BUILD_DIR} ${PARALLEL_MAKE} ${KERNEL_EXTRA_B=
UILDARGS} KCFLAGS=3D"${KCFLAGS}" KAFLAGS=3D"${KAFLAGS}"
++        ${MAKE} O=3D${KERNEL_BUILD_DIR} ${PARALLEL_MAKE} ${KERNEL_EXTRA_B=
UILDARGS} KCFLAGS=3D"${KCFLAGS}" KAFLAGS=3D"${KAFLAGS}" ${SBOM_TARGET}
+     elif echo "${DEB_BUILD_PROFILES}" | grep -q "kbuild"; then # Build ke=
rnel scripts and tools
+         ${MAKE} O=3D${KERNEL_BUILD_DIR} ${PARALLEL_MAKE} ${KERNEL_EXTRA_B=
UILDARGS} KCFLAGS=3D"${KCFLAGS}" KAFLAGS=3D"${KAFLAGS}" scripts
+         if grep -q -E "CONFIG_STACK_VALIDATION=3Dy|CONFIG_HAVE_OBJTOOL=3D=
y" ${KERNEL_BUILD_DIR}/.config && [ -d "tools/objtool" ]; then
+diff --git a/meta/recipes-kernel/linux/files/debian/isar/common.tmpl b/met=
a/recipes-kernel/linux/files/debian/isar/common.tmpl
+index b7001ff5..0ca398b8 100644
+--- a/meta/recipes-kernel/linux/files/debian/isar/common.tmpl
++++ b/meta/recipes-kernel/linux/files/debian/isar/common.tmpl
+@@ -12,6 +12,7 @@ KERNEL_PKG_LIBC_HEADERS=3Dlinux-libc-dev
+ KERNEL_PKG_LIBC_HEADERS_CROSS=3Dlinux-libc-dev-${DISTRO_ARCH}-cross
+ KERNEL_PKG_KERN_KBUILD=3Dlinux-kbuild-${KERNEL_NAME_PROVIDED}
+ KERNEL_PKG_KERN_KBUILD_CROSS=3D${KERNEL_PKG_KERN_KBUILD}-${DISTRO_ARCH}-c=
ross
++KERNEL_PKG_SBOMS=3Dlinux-sboms-${KERNEL_NAME_PROVIDED}
+=20
+ # Force creating debian package with valid host arch for -native build
+ # Use a cross build to comply with arch specific kernel defconfigs
+@@ -42,6 +43,7 @@ deb_libc_hdr_dir=3D${deb_top_dir}/${KERNEL_PKG_LIBC_HEAD=
ERS}
+ deb_libc_hdr_cross_dir=3D${deb_top_dir}/${KERNEL_PKG_LIBC_HEADERS_CROSS}
+ deb_kern_kbuild_dir=3D${deb_top_dir}/${KERNEL_PKG_KERN_KBUILD}
+ deb_kern_kbuild_cross_dir=3D${deb_top_dir}/${KERNEL_PKG_KERN_KBUILD_CROSS=
}
++deb_kern_sboms_dir=3D${deb_top_dir}/${KERNEL_PKG_SBOMS}
+=20
+ # Array of packages to be generated
+ declare -A kern_pkgs
+diff --git a/meta/recipes-kernel/linux/files/debian/isar/install.tmpl b/me=
ta/recipes-kernel/linux/files/debian/isar/install.tmpl
+index 7975404b..2772b01c 100644
+--- a/meta/recipes-kernel/linux/files/debian/isar/install.tmpl
++++ b/meta/recipes-kernel/linux/files/debian/isar/install.tmpl
+@@ -77,6 +77,7 @@ do_install() {
+         install_dtbs
+         install_kmods
+         install_headers
++        install_sboms
+     fi
+=20
+     # Stop tracing
+@@ -253,6 +254,19 @@ install_headers() {
+     kernel_headers
+ }
+=20
++sboms() {
++    kernel_sboms_dir=3D"usr/share/linux-sboms-${KERNEL_NAME_PROVIDED}"
++    destdir=3D${deb_kern_sboms_dir}/${kernel_sboms_dir}
++
++    mkdir -p ${destdir}
++    install -m 644 ${O}/*.spdx.json ${destdir}
++}
++
++install_sboms() {
++    [ -z "${kern_pkgs[${KERNEL_PKG_SBOMS}]}" ] && return 0
++    sboms
++}
++
+ install_kbuild() {
+     kernel_kbuild_dir=3Dusr/lib/linux-kbuild-${krel}
+     destdir=3D$1/${kernel_kbuild_dir}
+--=20
+2.47.3
+
--=20
2.47.3

