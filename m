Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.0])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8468.1797592518783458604
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:15:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=h6l0z8rJ;
 spf=pass (domain: siemens.com, ip: 52.101.66.0, mailfrom: felix.moessbauer@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoFQVftzN97QaxCWDyMmX2dVbtpL/iGChrVW5jWfHHzI9e+QOR4/rcK+1RB+3UnsqsvE21jwkLWSrl5tSLKMb8Ykvm03XsGKDGCWYDupznK1UIV+jsF5sseRgeV2UQTw/+ZCCcXjPuYtn3Gs9h2GdjB1roXFftxZqDkhnPbxEHSt7lHEWgAlyMQn3S8JJK0nlg5zGwgRayrxS6lGvMNJERUXY8VylYZnG619H564V0qXrtTJBYFZuj3cWIKuZ3TKs2knANEL+rZwS2I/j41EW3BltIApVCB4HkIh/jBdzpNUGcKFICuiLMPod2Ai7SCLiNY/JQiuTnUxoIwPXAG/Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBrI96BoPdzvOgunfOOAFicWIWQW0I25QKEnmKIYRKM=;
 b=JeN3htn80mKbpkrfso4kRsVO//LtLgi+jszSHCjHXpJ14H7EgphLyO0um5hUHlF5CopFKRRYZP/Hn/MZGraQdmlukQnMYQ/ALLFnpKvZin+EvzZIJm8AFPm+f1pyMy0uVUIa7VWoT4D6dxQq95ZWCnQ1d2PlcQwtS+k+zTtpOg8+zK0t787lXnzxnaQKJrfcm0Ds8F9jdck94TOh+lP4s/Lou6bCt+3ie/J9qcf8k3YnVtFW9LudImtH/GEeRuSOCTM9klzUxFPkAWIDSqTgRs1QD3rdJCAir3QnlpEIrqWs9EyUKzgtRYBU8Xp1XiC2DkQ1JdUwkN65gbefDJjtFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBrI96BoPdzvOgunfOOAFicWIWQW0I25QKEnmKIYRKM=;
 b=h6l0z8rJ4F0His8CYrFz2BzUFlJfHmqObLeMGX6j0t8XcefTZxBQAhatASnZAKM+jbJszakhc67jyYZ+EWPiBsb8qtbgrRP1ZBeiHSL5IIhk4fQMMkLRsm72kojNRYYE7+3MQMK/KMwv+w5TK+KaD5SJMGGK3tNW0YduhBhAUEKTg+WoecoiV8ShwgfYBTL74wWV81r7w/W9hsmYLgWCQB7UCVTr2L4DorLwkGEsgaMefwUV4LlIQ4Ri/qkHb7SdRA/NPB3F5JIRLBSPoKn2SW8SeWlJkwGUwILHZYUKN0qYFXObE02DA06Ejm6396FcBJb+qjx+D78ZBu/PTjHyAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by MIWPR10MB427287.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 11:15:15 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:15:15 +0000
From: Felix Moessbauer <felix.moessbauer@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	quirin.gylstorff@siemens.com,
	Felix Moessbauer <felix.moessbauer@siemens.com>
Subject: [isar-cip-core][PATCH v2 1/1] efibootguard: disable testing instead of removing it
Date: Fri, 18 Dec 2026 12:15:08 +0100
Message-ID: <20261218111508.832639-1-felix.moessbauer@siemens.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: AS4PR10CA0029.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d8::18) To AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::10)
Return-Path: felix.moessbauer@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR10MB3956:EE_|MIWPR10MB427287:EE_
X-MS-PublicTrafficType: Email
client-request-id: 497e64a3-dd83-49fb-a495-a0dec031e778
request-id: 77b409d6-30ea-444e-1321-08df5cf8311a
X-MS-Office365-Filtering-Correlation-Id: 77b409d6-30ea-444e-1321-08df5cf8311a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10070799003|11063799006|12006099003|56012099006|6133799003|3023799007|55112099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Fpwu17c+fcwoEFFhZ+HOK65ot1gFP5HCNYuEZpS+Wy5PMdhCKLCCpOzmDLAZL0xp+nhdJx/ykzWoW44b8kRrlRbm5O4VGDpNL0D30SWclbI4c50KM+YffmScMMfe03atusUZh3jlBdUAnm28Y2tlHf4sTp/qtgYjw5YI3VUpFSwtsu64buTTdnwz1vXZsbQ7dK9IMsoOXJMYrEPwWhOmYfjw08FBaGKDWCKUZdTfxgO+gSQZpERam9EDafCUEWTLug3VbHVtz8bdZxim3Y4BvwB4W5dBcVlVzyTNt6ryoCtnOoRTfQkfe5zz67vi6CVXhoNS3koLtRpTsx39qczTIlzc4mWMFkuSXHFKcv/hgiz970sDziO6wFhFZQL/Ix3BCvxwCDVrFAEFonwJaJmghUFdLtJU527+hHgoQoDRZUe5C5XbYybvm3ZhOyzAJcyU0Y7LXO2QJFD7NSNb3oJl5zQ4TxWJfPgOEujDfOFAavdS3uVGvD6AsRMxLtd7gqsfCEho5eZSegytWc7qcG1MMo0ZhHFR6C5XumRi9wXJXPwpS/QAvJWL3NhYLF20rgfZneYfEDDVmCQItYtEPQMEQxpcyinOF1AKMefvH/fefdX2eyOqRr0lKrpdfdGNrMrZ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(11063799006)(12006099003)(56012099006)(6133799003)(3023799007)(55112099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3qgbYa65DIovd2+RFg9Gwn9rhbiIXyDasqEPscIyZa6/TTJOPJMQp/9r1115?=
 =?us-ascii?Q?AiGVruPeb5jHV98vE3D3/lWiQ/3xjqgorQE+nZabMA7hhcPNv9QbE5p92o7y?=
 =?us-ascii?Q?OfBO4bqkKsl+AmGKdmmlHFLwETyGfs5PcnrcoAdv/iDfK8SStZxaTdBDaIqt?=
 =?us-ascii?Q?O14Hd/dV2gehqqWpYJRvfdqeybSVoY70faXukeTHN4j/BdZAVfzT7zW5nl+w?=
 =?us-ascii?Q?mwg5kX+xAA/mwtyoMXthTxEsYpbhtbBAS0V+oU5oKVgJjUTa4MccaECtjXgJ?=
 =?us-ascii?Q?a3GjBk//VyxcGDm1bNW6FespkSsmQUwoyybth0NZ1foXGp64p0lG8hcKoXzG?=
 =?us-ascii?Q?yDkbne/fJ3Q4eInLD3k4LvZIk0PQ4u1BePpD8Mbqdv/AlhZYZ8yKYEfdMyWa?=
 =?us-ascii?Q?E+47hCB0UG58f2nBfZhZUBU22UGKLeRaFYrpjPZMmrUwNCfzAbxX1JHG4i40?=
 =?us-ascii?Q?Q/VIWxuV19ths5MwuuLltWltT5FNTsWBcOQIdyLgc0uP+Gs1FW0LOOq9v/fU?=
 =?us-ascii?Q?SwYEoJk+R4o7ISieUF3jhv7gFr0EKWFiSmLJiK4yPs6AEnC5AsEm+34m6I04?=
 =?us-ascii?Q?Nv5Zd5M5y/pL64bNwxmS3leUeojukPhEHa01Dg9SVH/RBxvZm5xlPfJxoTSA?=
 =?us-ascii?Q?9Ooj7hy3rc5QwQb11VaHvTrFqJ30ZVs2Uo6crNsZ5TPSMZgZCqdwICmBliS1?=
 =?us-ascii?Q?WK/6uUm7wOlqb17BYwwjBhc/uG/ZVBO6mRwjeWPCwMRMNyX36m2tPwsWGwf/?=
 =?us-ascii?Q?t6WwnyjS1ShD1uKH6QvqrOc3SH8VzjLEgrinMvn78OcUgUiJ4Hcl1ev0yIRq?=
 =?us-ascii?Q?WfbGLCp7jtzSMWNDXZI1+d5UIKfnTRjzueGlKKXZ1dLZevZJSLfbpTOsqtPT?=
 =?us-ascii?Q?gy4x111ETPCNJR8YHALy0aHZAdgIOT1Obvj+9hqntd84Ho6i/xUGxBTQywos?=
 =?us-ascii?Q?To5WA/DlsNMLhzu+Y3JZOBJV42SxF4LTC2ZNieVhOUrQ+smb5qOa2fTi8S55?=
 =?us-ascii?Q?HjgXvNG+q+x+93S94Sc62EDXHRZcsrJjfcZizvEIUQj7nu1suhMFqTbSaro4?=
 =?us-ascii?Q?bKCk4y0bwHJyvzkTLLGQppHrkIQwBp0IUSorWVfKZjHzFPZT4QoHeKaFZ5oL?=
 =?us-ascii?Q?oujXi/msx3WTOwIatHYxEuTzgcw/uSyUrNPGOJJdIj7JLfV/Xa8IYcUSXUUY?=
 =?us-ascii?Q?RE37cGyllqiwFLddDs/JJ92009Afl0KgWVkg4CA46W0dw4+2wNQNzHBD0bSi?=
 =?us-ascii?Q?OjP3PXCnMq8ieuw1A83DeBFowuQJKJYgY9k/khl/quR8K2en1FvHPp5su9JT?=
 =?us-ascii?Q?Zxlt+IAqhtv+Jl7uHEh6EJKZUoYmJkhokM86ZFOsbXWhDvd6TyzNqJg0Nvd9?=
 =?us-ascii?Q?sz0xerSrWSZi8d9jkF06Nc59amitQLP+uhEN9D8GD0UJ02w6nkU4oLQ2EC5T?=
 =?us-ascii?Q?7WJZ3rISshCj03H+2l5gDL7UQPbrsNN7qPpBkidlicy+71ez1HmnZMz9ZVlG?=
 =?us-ascii?Q?w9BXvZMsv9nW/T4QJEkD1HW2qSk1kAIWt43vVUcge2twZ146OXr8/sqJ9r50?=
 =?us-ascii?Q?gWuCPsSdgbCX8PqVPuiujoiS6CABMsZKqsji38ALYhhYJcWtBCQTuS+RNvO1?=
 =?us-ascii?Q?DVAkcO9BS8a1FeoRTC0e7uhgtvikDFHMZw7vdJcYkYJX7XT0WwwcCNczsacq?=
 =?us-ascii?Q?acvn5sexW+7aBR72kxtAKTYRl4zv45YBuxCSfNrAzMqbiJ/JNq53UQ41azai?=
 =?us-ascii?Q?2BRUXRC0rJYTJb691zTOw1zBEB+YdKRpY9wj5iUPFZQVnD40HhpjfNMYFKpm?=
X-MS-Exchange-AntiSpam-MessageData-1: 3AzUswixhbGHGxZqpFcnwbx0fllu3sNk9+M=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77b409d6-30ea-444e-1321-08df5cf8311a
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:15:15.6518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aezURmCdtSlTSdX4hwNFVAhlVYXZweB43MxwYjcVdqxV/dG/WWM/Z/Wz8vKGNvbDI2HLn2H7rKLH/A6YksPQ7Mpffpq/A45ZNQKyWUEHX1c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR10MB427287
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:15:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25443
Content-Type: text/plain; charset="utf-8"

The tests cannot be executed pre-forky, as the necessary dependencies
were not available in Debian. Currently, this is implemented by patching
the debian control file, but this also disables testing for post forky.

We change that by just setting the build profile / options, which also
allows us to drop the patch. On forky, tests are now enabled per
default.

Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
---
Changes since v1:

- deduplicate inline python string for EBG_NOCHECK

 .../efibootguard/efibootguard_0.22-1+cip.bb   |  6 ++-
 ...vert-d-Enable-unit-tests-post-trixie.patch | 41 -------------------
 2 files changed, 5 insertions(+), 42 deletions(-)
 delete mode 100644 recipes-bsp/efibootguard/files/debian-patches/0002-Reve=
rt-d-Enable-unit-tests-post-trixie.patch

diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-=
bsp/efibootguard/efibootguard_0.22-1+cip.bb
index 570f42f8..9fe2862c 100644
--- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
+++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
@@ -22,13 +22,17 @@ SRC_URI =3D " \
     https://github.com/siemens/efibootguard/archive/refs/tags/v${EBG_VERSI=
ON}.tar.gz;downloadfilename=3Defibootguard_${EBG_VERSION}.orig.tar.gz;unpac=
k=3D0;name=3Dtarball \
     git://salsa.debian.org/debian/efibootguard.git;protocol=3Dhttps;branch=
=3Dmaster;name=3Ddebian \
     file://debian-patches/0001-d-control-Make-compatible-with-debian-buste=
r.patch \
-    file://debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patc=
h \
     "
 SRC_URI[tarball.sha256sum] =3D "6c68c541311dcc8c2be0042f7887acc2a24d2ac68a=
88d426380fdbda9f476ae8"
 SRCREV_debian =3D "5d27085b1fcacce130deecc5347792437acbeda6"
=20
 PROVIDES =3D "libebgenv-dev libebgenv0 efibootguard efibootguard-tools"
=20
+# deactivate testing, as only supported after trixie
+EBG_NOCHECK =3D "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME') in ['bu=
ster', 'bullseye', 'bookworm', 'trixie'] else ''}"
+DEB_BUILD_PROFILES +=3D "${EBG_NOCHECK}"
+DEB_BUILD_OPTIONS +=3D "${EBG_NOCHECK}"
+
 S =3D "${WORKDIR}/git"
=20
 PATCHTOOL =3D "git"
diff --git a/recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-En=
able-unit-tests-post-trixie.patch b/recipes-bsp/efibootguard/files/debian-p=
atches/0002-Revert-d-Enable-unit-tests-post-trixie.patch
deleted file mode 100644
index 2eb3c807..00000000
--- a/recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-un=
it-tests-post-trixie.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From dce9246ecb5935d815a1b2c1975af00d542da562 Mon Sep 17 00:00:00 2001
-From: Jan Kiszka <jan.kiszka@siemens.com>
-Date: Sat, 13 Sep 2025 07:29:35 +0200
-Subject: [PATCH 2/2] Revert "d/*: Enable unit tests post-trixie"
-
-This reverts commit 2bba3769aa3a6d80180ed96501e7b2a852f30b78.
-
-Only supported after trixie.
-
-Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
----
- debian/control | 1 -
- debian/rules   | 3 +++
- 2 files changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/debian/control b/debian/control
-index c56dd1e..684fc1b 100644
---- a/debian/control
-+++ b/debian/control
-@@ -7,7 +7,6 @@ Build-Depends: debhelper,
-  check,
-  gnu-efi,
-  help2man <!nodoc>,
-- libfff-dev <!nocheck>,
-  libpci-dev,
-  pkgconf,
-  python3-shtab,
-diff --git a/debian/rules b/debian/rules
-index 12a3ffb..ee00053 100755
---- a/debian/rules
-+++ b/debian/rules
-@@ -20,3 +20,6 @@ ifeq (,$(filter nodoc,$(DEB_BUILD_OPTIONS) $(DEB_BUILD_P=
ROFILES)))
- 		tools/bg_gen_unified_kernel
- endif
-=20
-+# do not run the tests until fff is available in Debian
-+override_dh_auto_test:
-+	true
---=20
-2.51.0
-
--=20
2.55.0

