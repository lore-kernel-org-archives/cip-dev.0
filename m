Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8116.1797591078547288499
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 02:51:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=GES0S1Qb;
 spf=pass (domain: siemens.com, ip: 40.107.159.16, mailfrom: felix.moessbauer@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DdsNMV9WZ1RlxP/0xn7L7sLWG9uTRWfpJXyZD0MuNTRFD5KEBjwjYfs3vs0lTfiQ5d/RWlS6SN9SFMnL82PfPoIDPYEMZfeGhUcle4eYo2agMxts6TDDdaULqWF/zsf9APoCVdwji5KolxjfWkUg98bpjEzRuQ3ZYsi1xXphAGzd+FKMLwhp3y69loZvejjnuAQY8KoNN6l5jM62/cwdBQ0rt3ERHmkc0jo+OrER9YB9xJS9ysP6+CtAHItdQrkwNG9TJjNCi7WLl9nYzW0Xl1bgZDDq25Cu+KkpgnJ6Lcy9cPgBxxIT2cu93bGD4Z/0ne7cB1zMnM3NyKk1KfyVCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=By/sDpxRSrnNV2YE/zXC4L0Rj3JX/lB8R/D1c/sfABY=;
 b=qRBSzI2RD3ahjD70fZtrOkJZBMUICRyGXkKi/TPsH7fmoF978+qvlHFM+Dk4DwVY4HdUDdU4CuFQwHwmjzlFG+c36gBZXDUNc2j9cRwSxunLoOQpYmX5wkuMIQOuJI9+/K+7odGbdCgld3NjLkyYu5NhefOjti36ETE2MXbiZZQmWoVWeTV93b8kWKq4k5Koy4WvAb7y/FHKLdySzlS/xtR3oUu5A+ijA/k0zAiNIq9doAg07ZVSTkjVIYwp5GA2951Z37WvBIeiaft2EXK3TdLAx6xgG3wnFursorDlaJKDvQYbKByC65V9qAz9dz3rugKpEBgQ23znNLiQJS8i8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=By/sDpxRSrnNV2YE/zXC4L0Rj3JX/lB8R/D1c/sfABY=;
 b=GES0S1Qb1Jl9coqzaHz5rFgcjKx1UjxAmv8TukK52iWncE8TGCfzVfg6br577fDHYdKzu1+OtexgrC0XK4ZNg7w78pQXCUUHYvY5oMtCtb87PHnh/FIEOsiLFZVgWMjQhEAPrXWaCpZq5w2PcBLShA+AlSlEQlDIAzxMq1TAw+9GcBVP+dwlpNb4tmBeWfZUeeU4cjACYhyAHzPZbX5X24jOw5vetz6kRhtSUjVP98YAUw6cz1XoHSEAqyrfKXLHV/JxM305YC+jc00URdOyUlERo3BJHdt1oQcR80IhIOd5spibdA5eNbGBJ4Qh4GJ8Pgt2sJG5bC6VN2qOmiovLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by AS8PR10MB5952.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 10:51:09 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 10:51:09 +0000
From: Felix Moessbauer <felix.moessbauer@siemens.com>
To: cip-dev@lists.cip-project.org
CC: Felix Moessbauer <felix.moessbauer@siemens.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Quirin Gylstorff <quirin.gylstorff@siemens.com>
Subject: [isar-cip-core][PATCH 1/1] efibootguard: disable testing instead of removing it
Date: Fri, 18 Dec 2026 11:51:00 +0100
Message-ID: <20261218105100.682871-1-felix.moessbauer@siemens.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR0P281CA0046.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::23) To AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::10)
Return-Path: felix.moessbauer@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR10MB3956:EE_|AS8PR10MB5952:EE_
X-MS-PublicTrafficType: Email
client-request-id: f4f55447-131d-45fb-9888-efe433962b4a
request-id: 652a293a-3200-41b5-76c7-08df5cf4d31f
X-MS-Office365-Filtering-Correlation-Id: 652a293a-3200-41b5-76c7-08df5cf4d31f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|10070799003|1800799024|23010399003|366016|56012099006|11063799006|12006099003|261009223027099003|6133799003|3023799007|55112099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: vKsLM6S6EVGo04tUjaRBXLsQVhymqoqpx7qn5KTGjG0ZSHEHjSpsi7RwLooIjldcFy6QPkhparqRm0Y50w5JHzcp1LbjiLoHMrYkXS0fnhyKs8SQ2urkGk8qqu462ZzUTzNICTrPMj7kPDZWaTfMQYLlcDODEzrUYxaAPtkgnfpf5ZMBEGalnc1wwnTqFelDJXLtcg6+u6T5OLhd75pKxj4zfz9xNxVAIhMY41OXz5xhhuQ/0+idScMXxDEhkNq6IrSCjdW27A3HJ+nobC5yeK3o56g+mT6yNNp5OzeQARpjTpYFjpl+hwSGyH7lXEQpxYn91C/UWm0XQsEw4w7eQdM8f1Iv1mHYLQMnlASop6Q2PKT+htF3/lO0O+LClw2dKQB6Hv8vsjFZ4H2ifZJIOW94cbW7TUcad1KhlwmLog/Q/s+mKaPc6CJz1gtOBTaCvs/j4ur92BC13qQiE+CEthXgukm2HSMGGXn/eYfL1x0I0UW6vupsmiyflOXRWgwrdRr/WzFkEjjhauIPs5d84TiqYMwS3kkEDxyUsee2OI5fwNj9JTw2dBv+VtHrXyBfpMtJgiI8CXC3AotOmMkw0nxnEf2HapVfWlKyCcuvvUfwM69du6+rCxxt0dm1p9I2
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(12006099003)(261009223027099003)(6133799003)(3023799007)(55112099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GaykQZ+UsfEfams3iJNt9pSR7IoowuOsCyKS5v4fjhhNTUd/xIZYYRoKMv6t?=
 =?us-ascii?Q?oA3PRL7I/7+/S1jpuwQ+7qdlVvR2QrrHsz1pobiqs84Rodb+Wb14q7RAPaPe?=
 =?us-ascii?Q?AKh+XyEYvY0ZE2BxKM5eo9G5SgVLU7FGzEQP4ApvPtPqG+sbHWgajcuNW2a3?=
 =?us-ascii?Q?e/GN+xq5fGS4uSSXzOaDv4V3t2g3xthEgeb+ripXB+6+DlPMl1P6Wty1nUpt?=
 =?us-ascii?Q?SeiUcS9IL5c0L9+dK7vUOfz7qK9oIQcf1m8i0nw6wpvx6gP44n9HxpqCMh4/?=
 =?us-ascii?Q?mFJHV1eaSsZ5cuUrIe67/SdWhVqqNcPvNo38HmqJgcXJYaSnq4Uv/5s/2SDy?=
 =?us-ascii?Q?3clvr4bmZxpA2b4EkctYYoaISXO6lNcAh5xXKAUcovyFs9Wb64qqvc5A1M5T?=
 =?us-ascii?Q?krVUyvaG3EhFBjRRAy/d6fsqB+xuVg5WM7ezmryFEtgHt7sTu5LP1IonBNrE?=
 =?us-ascii?Q?K1RxV8fzOPjqejV0FTRza+d3v3W77EHRut7X4hgz16pzsWb8ng5MKRPJmuqj?=
 =?us-ascii?Q?sGoC5GW13XSoHQ13kgFx+oGn+gG4fLbg98Wd//Vmx3o/r0+tKSl6Eo/yDurU?=
 =?us-ascii?Q?2xPaXXtL6tfdCF+bRkWbQD+ZjT8YmjT1uiN8T4ajmFuO2HuFrnW0134O4tJ+?=
 =?us-ascii?Q?Edl/ALjdWGalJHeYhEuzJxnTvJglggZYTJvdjxKZetinzQWkBFHDleUUlRQv?=
 =?us-ascii?Q?Gxby9RgcC3HZ8WI/lNSIe8I3SYCDt7lOFkduZDRFUPVpaur1fGqG4+bf3VKd?=
 =?us-ascii?Q?NFpD5clmOQnb8UnwnAR99r+4ob3vDIyWNiRszg3X2WXFOd4mmgibYEQOCBb0?=
 =?us-ascii?Q?NDJ2uJFvVijh4VlwcNlDd91w8FWeI62lHkeg7iTLHajme/qIWNKtmJpD1/xP?=
 =?us-ascii?Q?Yfg8dTjJhxFZwiVD+cMZQ6VgTCVw1YgZH/V6dpqcwjzw/etVyPSuTfFZ8xWp?=
 =?us-ascii?Q?phjf5/vqbx8Zu2/qv4nGTEgaXad9mOUE33O3oMyamWGIxSKNbsx1V3CuAHuE?=
 =?us-ascii?Q?3x2AE/5PIkzGGFHMZEM+5ZNyPL17oMmLE20Jy8oCBJjm7UUXKsC4ivXT/P2y?=
 =?us-ascii?Q?iEn9IUOZ3oPHt/NeKG6FIhpYyZPCUxM/ExPq/z4XjsKXQ7Eczo4d0FcfdrMz?=
 =?us-ascii?Q?gzURVA0+uqgAqDQX1ZqmqEfxnOAu8ir+IxNrVONva2XccC8XtjJDG6y4YZVK?=
 =?us-ascii?Q?LvkPal/+aC0RpnjcaXWtBhqphiOOdfF7XOurSTE9c+3oP+P+BFBzpdcKdFlL?=
 =?us-ascii?Q?L44ICz0nWIUhB68EIU83/1Bb902LquzEeVNZsOhojz4ACIj10TiwC9UPciYw?=
 =?us-ascii?Q?hs64hrG1wCOk1RDzAcrNH8T+mlhOFoe9mbeTIfvMbxglAwcYRBV4OHZOaZbF?=
 =?us-ascii?Q?aEPRCMHNKIGYi9eiSLtqVrBHHd3CuTzR08xdAEYWq95hYjkggUFFQcu6AsDl?=
 =?us-ascii?Q?QNyIA0HXqgO+HfdJm+CrDIg0g9+O0VQ9bjzI93oic3slgYxRSb+WG1L6VHYQ?=
 =?us-ascii?Q?HArA/zE99+0XbVGBKLAazJfYIM2VdNi+791PwvuEsqz8r/fJOgD8cDsYQEC9?=
 =?us-ascii?Q?pEQqphzHtJpI9wiBhuYADIvKhm9gq/ZRN+VfyPwBlR5ZMIStLRVu4d373yrr?=
 =?us-ascii?Q?cpGy/ZZxMitpnXCwT5lpfrjhyNVQdgC+fRXvkT60GWyZnubEP4l00dBIGPjz?=
 =?us-ascii?Q?lmq/sm4ii3F/UG4ZYjBWGf2VXt6wph/vC545gxlDWLmeHm5JOfgLkfyW6DhH?=
 =?us-ascii?Q?oxzMBx7dVbatgxCujBC/ljUv553lX4PGg3/E8mB0zIDQepG5wTOLHt5I1zOy?=
X-MS-Exchange-AntiSpam-MessageData-1: PoVoI3EgyJrkooVv/tLzn7om1sAUQE5zGW8=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 652a293a-3200-41b5-76c7-08df5cf4d31f
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:51:09.4999
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /FJ+ni5mg3Z6bknJWk/1WZa8/8FqsXXVPLNLQ5HqsexllUkR0mdRZr1GAPclCGnJmA+zD0PawPelY2TFvWjS/vLzys/1SAblA/Z7f2IHLhk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB5952
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 10:51:21 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25439
Content-Type: text/plain; charset="utf-8"

The tests cannot be executed pre-forky, as the necessary dependencies
were not available in Debian. Currently, this is implemented by patching
the debian control file, but this also disables testing for post forky.

We change that by just setting the build profile / options, which also
allows us to drop the patch. On forky, tests are now enabled per
default.

Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
---
 .../efibootguard/efibootguard_0.22-1+cip.bb   |  5 ++-
 ...vert-d-Enable-unit-tests-post-trixie.patch | 41 -------------------
 2 files changed, 4 insertions(+), 42 deletions(-)
 delete mode 100644 recipes-bsp/efibootguard/files/debian-patches/0002-Reve=
rt-d-Enable-unit-tests-post-trixie.patch

diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-=
bsp/efibootguard/efibootguard_0.22-1+cip.bb
index 570f42f8..601e12e2 100644
--- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
+++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
@@ -22,13 +22,16 @@ SRC_URI =3D " \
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
+DEB_BUILD_PROFILES +=3D "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME')=
 in ['buster', 'bullseye', 'bookworm', 'trixie'] else ''}"
+DEB_BUILD_OPTIONS +=3D "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME') =
in ['buster', 'bullseye', 'bookworm', 'trixie'] else ''}"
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

