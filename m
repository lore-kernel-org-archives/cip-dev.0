Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98261.1797334912432433331
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 03:41:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=e6QY8HE1;
 spf=pass (domain: siemens.com, ip: 40.107.130.28, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1Epldo2A1zMfcx7JnU+VL+gndRWt81Y0Vp5pIv6riM19WkdqdI6CTSMpZ2ToYPxw+laZaP6KiB3/CWtmJ60S5h+j8Hrj+8B07rHOomeUQWi/tJMrALGxPeN2ngdQTRXed0a0G4r5BpNb3mZrf61FtKbA0Ik9L7XwacblLeCUB1d3MvdZvEfWQYsg9q8HZjyj3UXA8NJrrulc2fAcQbR/PHyjW3F2zkF/F4XCSOBwVLXidZ0s0OXBiHqEsVZFCKPUlR8xIys6MoiDZ5Vxorqz5WeUefRHCuDhIrQz4r+ASXMwax4/ZzagXcTs56gJDSjLcKni8llD2dTciQNyKzWDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bkmgC/TAFkmDvIKEIWHNZxkniNgkia+p69i1yhIAVD0=;
 b=HZC7xEK7LNHM/8rTeAgOIT3uHurcK1aUbiCePuLysSCxjBm+8cx2NfAspf4Io4MLmCDVo6FKCX855YTgJgPQMfy5CBuY/NZd7pWgfeaxTIsuP2pvdXSVK8vq8ZJhKD0vJizDqMbFJizTEhLfd6IkG8dCeNYZlt56fOHGirGCrJdXv6SgfvtE6s4e9PSDFQhkwjAFy4Kh8p+C56feRupGZQt/RYmG9MgoiroO0VnJiE9LObFWBrRXKbPKiuWkx98ELl5Wc8V2HBALVifWpGA1noQncCByRgnaUsBEoWc7af0Sd7/p0am7jzVZm0zUVLF2Jjn7KCkhRBE4TXOri0aShg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bkmgC/TAFkmDvIKEIWHNZxkniNgkia+p69i1yhIAVD0=;
 b=e6QY8HE15cxrWaArIjfJNwU4d44JCT85wLdWUvf02zxE2nbgSWHF8P4wFyz5zcdLXzbls8PPWBFNVYpIQ8ldX80goZ5LurIh7TahQz86On66znO20rhi+2Y0kZqLVAkP7RsHPmWp7f5FUs2lYswYZxhmXlQ1irkDxSbpMvJN7wSjmm3oH0u5xytoJKkxjVdSmk4uAvah3PFmD76NftGRZxu38xU+n7mHJmSCIL3qU6/I9hvyoioVpM7Yb3EBjP0H/Oh1zebx7ecPU0nY0bRcTl0zHus8RkiXDhIKSpBjUkysNKz87ibQ95CSiqMgj8w200aMQfXNGZrvcT9NhMlMAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by DB8PR10MB3689.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 11:41:48 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:41:48 +0000
From: Christoph Steiger <christoph.steiger@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	asmadeus@codewreck.org,
	felix.moessbauer@siemens.com,
	quirin.gylstorff@siemens.com,
	Christoph Steiger <christoph.steiger@siemens.com>
Subject: [RFC PATCH 3/4] linux-cip: enable kernel SBOMs for linux-cip 6.12.120-cip37
Date: Tue, 15 Dec 2026 12:41:29 +0100
Message-ID: <20261215114130.455776-4-christoph.steiger@siemens.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215114130.455776-1-christoph.steiger@siemens.com>
References: <20261215114130.455776-1-christoph.steiger@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0383.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::6) To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|DB8PR10MB3689:EE_
X-MS-PublicTrafficType: Email
client-request-id: 94ab62a2-28c0-40c8-a156-65b2fb364b37
request-id: 6080b1af-79cd-40f5-4cbf-08df5aa0674b
X-MS-Office365-Filtering-Correlation-Id: 6080b1af-79cd-40f5-4cbf-08df5aa0674b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|55112099003|10067099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: u5OjycLqW9gjmmTN15m0U7rSX/uGuhpbjomurrBreY/VkH6/9lI9/Fk5pT/G2nggare1Aw5GLCZEei+XUhqJ4ff/HqzMH9vQViDZHei2ZqefyNe+Xx4cMau4M0d3iCC9l1Uqphwhd9nlngZkMZ4cJwjy/GWSe8Bqo96QhrzMMiuiRLB9SmQR5ybo0MeGUzFlre1Sh9nOngqsDMHK+6dUzFOWOBZaAAVGUiBLW4R6UO/Di6tJ/XgPHWi8N+8qsti80JQiYRHGS/WaLWUZXCfczAT2R/SMNT3BcHzrQOeK6L+j5qWYgEVe+SWtpN+eeNLjQQtrfMkhOATqjPkJx3p/H2MnTexibyKgar6IqgKcSoZVpvFePTwwVIgQIHX1RxeG5lw6LqPlhpZIxvaVbiXFkb2q4L+h3ckI28TY9ElHNqIXw9xozhjYdd/EE3MqtdLPQ/wihakqxyhzhuDjE6y3eubj+cpabEKZLlDAGivZ6v9yNrqMK+Y5y28gJ0UBOwYpWX8xvREvpzijUx4CuL3bTbKwZahWf7F2nYotvJVV07mRrcvaHLxqBSZZVP8Hw1Y9Mp4d64bq0CV/54kC3WZQgIKihfjlFU5EYYunaDcDkdaZXEu2SPbqiTEQvHaZSmUgFvcgLghCtVwr2/IUjBcomoGZtSj1VChDwi38cwXsyIs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sEgwLHzfuuelDtJ+BBP+Q2pz2q8HUV7AYSjJPuAfSCwJxCyDMVGMAIlZucH6?=
 =?us-ascii?Q?qYlptSFgZKx3eDaNEcVufW/dbKxax9JgHjLQ91jB0HtSssOrFxEydbncxOeo?=
 =?us-ascii?Q?5F0Fk6pbcNRSwFZ+pfwLxqtnUzHqWO6dY/8Ij2Mz3ZWv+uqqO3ErxVQkaHDK?=
 =?us-ascii?Q?qv7ktfy30r41F1wayytVMQptGH4qDBZ/GsNeaPhs3vX42T+XH9D/2tHziPWp?=
 =?us-ascii?Q?sHMpeAp0QzADD8TL4cpHIDGDpe4eUhV/h0p9npBRnxWadc3lY7RiNCnULdma?=
 =?us-ascii?Q?XdkEcqYTahpppr2xw9DGnKNJDUlABnxeExitwMpOPItajpRo0EszJ0UHDt7C?=
 =?us-ascii?Q?mj5EGTHnPnIzmS1u981oWBty4CG7S5c8Nhc/90B1d6/pXha8tI0bSQ4geLcY?=
 =?us-ascii?Q?q+lMxlKXZCgfjs3nlAZFgjLQb62AFY9cr1G0U01dFjkU9F/Gw7wjocgKna9A?=
 =?us-ascii?Q?gK1fjPPrfvpbBVor0kNkZzsy/WJH5THfLw+IUACksk+8hTLh56N/ngDgIXWD?=
 =?us-ascii?Q?G/KvJZsYMFRtZ7h/t6gnsLB6GoyXHm2vJx84zzbTvgd/S6W/8oBbUFkqI9w3?=
 =?us-ascii?Q?2Qq6pg+vb5bDVXbevZrwAM14+k1EmN451yz/TLvz+7X9ZgYYEIf52q5mDPaP?=
 =?us-ascii?Q?87zMZ79iUlA/j8uRy+Y67taWHYYJGddh7nxfIj/04r3RmFvc5HFkzF+OC8Bq?=
 =?us-ascii?Q?8MPAUgNTEy/A3t51ETAMJ7mu8ghLj7ga9bhDLJnYE0Uu4Gal9Sp6pdnwW5CW?=
 =?us-ascii?Q?D/p+Jvk+26IRbKsrk+RceqJnJULUx8l7n6OLPG4OGeJ4UYBbwwdJ1xEjfZvb?=
 =?us-ascii?Q?9uJLcTHklpRWv8gJxaT676r9TEOY8fyEovrYKUAP5b/MGk5yGA0rMVyFRTLJ?=
 =?us-ascii?Q?UUCAxYkDlMdLDXImek889EhTDrH8L+xW0bl5IKtiFhxsxo45Wwen7o/EnjOc?=
 =?us-ascii?Q?FdUA/WWSDXs6+zXu7nA5zAAlWQfBvoK1ndX+FFZo2BdDU4oZX8Gg+ZcnzOT4?=
 =?us-ascii?Q?mONPUuMDYfvl5o2o0SxCrkiZpH+9xKu2SewnHwHEyBgYIWx4ESrAQ8JOiLS0?=
 =?us-ascii?Q?qYyA4spiAekTyl2CsObE5PFd9Mf256/eWGNax790aZtpZ3KlA9hbhYuDdlzX?=
 =?us-ascii?Q?8OzO0YVGcS0u8RTXd8gzNVLvPDCTeTen6SJ1n0aIKDRjRYSzurnFridXnrvs?=
 =?us-ascii?Q?mFiz76Gd3Eq1HAsr0k7pC53dV4IfRWwpJqU72LYpnqXgdwJGPc3/P9OZBm8S?=
 =?us-ascii?Q?dZfqi9Pa5zems6ZVOhgzbsfWjQzJPb/GsA7mKvLB5E4TcQc7NZehgWea/DQ1?=
 =?us-ascii?Q?k0b3B56CxMf0/bK3NhRSKGVc4vuPSd/US+kRUgdMtWSnqRYI0tCvML78/s07?=
 =?us-ascii?Q?yt3yz65MPuslLzaGNo/A1XUzwZ1x4iDVCS06G1nDqyGA3Ft7kHt23mBFE2/S?=
 =?us-ascii?Q?bwvk/8Dh1SIBsYlP55qPxk+0JXQuSKD//awPBH+xiR8wp9tHxj9MZyQowx+Q?=
 =?us-ascii?Q?UIgi8NvJNmyQwNyFDvwmHo6+AWDNTCQCvLepD3LiptQv3zMhaLQ6+mMmII/c?=
 =?us-ascii?Q?FtsqP7fTQKKR7g4fwdVa6oNHfwnrpMV39DyNjsUwPMBk4/ILQpuEVqoJD/oa?=
 =?us-ascii?Q?jOW+HHC9t/0JPjNqJwo4RxW8e7RocS+ovdFpzBVFHWI39pfPBmK7llQPUA/x?=
 =?us-ascii?Q?K2Uj876/L3wAoPHQp9wBq/5HERR0AT8ZxjAKdYYJ0ee034rpoqnCKhGK6KU2?=
 =?us-ascii?Q?vrHn7nd0PY7iNXuelxSOcO1ziP0IhXw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6080b1af-79cd-40f5-4cbf-08df5aa0674b
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:41:48.5547
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3ccdbjVQxkwVmxVStSAJsPQyzolicbbTEiaE/45iE/pQnuHSqpiilriwWpAnrDAdmNjjDuRJZ+VWmJo8d6mTxgJZ6VZBtThod5oOzEdWxMI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3689
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 11:41:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25401
Content-Type: text/plain; charset="utf-8"

Create an .inc file for easy integration in any 6.12.y-cip branch
kernels. Include it for the 6.12.120-cip37 kernel, as this is the
default kernel. With this kernel SBOMs show up in the deploy dir when
building it.

Signed-off-by: Christoph Steiger <christoph.steiger@siemens.com>
---
 .../linux/linux-cip_6.12.120-cip37.bb         |  1 +
 recipes-kernel/linux/sbom-6.12.inc            | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 recipes-kernel/linux/sbom-6.12.inc

diff --git a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb b/recipes-ker=
nel/linux/linux-cip_6.12.120-cip37.bb
index be528a9..87e45d4 100644
--- a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
+++ b/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
@@ -6,5 +6,6 @@
 # SPDX-License-Identifier: MIT
=20
 require linux-cip-release.inc
+require sbom-6.12.inc
=20
 SRC_URI[sha256sum] =3D "ccd4efa9830142f8f9d094ca610f767f39b6b7aaf790ed0565=
f2f09dcab3911e"
diff --git a/recipes-kernel/linux/sbom-6.12.inc b/recipes-kernel/linux/sbom=
-6.12.inc
new file mode 100644
index 0000000..93461c7
--- /dev/null
+++ b/recipes-kernel/linux/sbom-6.12.inc
@@ -0,0 +1,25 @@
+#
+# CIP Core, generic profile
+#
+# Copyright (c) Siemens AG, 2026
+#
+# SPDX-License-Identifier: MIT
+
+SRC_URI +=3D " file://6.12/0001-scripts-sbom-integrate-script-in-make-proc=
ess.patch \
+    file://6.12/0002-scripts-sbom-setup-sbom-logging.patch \
+    file://6.12/0003-scripts-sbom-add-command-parsers.patch \
+    file://6.12/0004-scripts-sbom-add-cmd-graph-generation.patch \
+    file://6.12/0005-scripts-sbom-add-additional-dependency-sources-for-c.=
patch \
+    file://6.12/0006-scripts-sbom-add-SPDX-classes.patch \
+    file://6.12/0007-scripts-sbom-add-JSON-LD-serialization.patch \
+    file://6.12/0008-scripts-sbom-add-shared-SPDX-elements.patch \
+    file://6.12/0009-scripts-sbom-collect-file-metadata.patch \
+    file://6.12/0010-scripts-sbom-add-SPDX-output-graph.patch \
+    file://6.12/0011-scripts-sbom-add-SPDX-source-graph.patch \
+    file://6.12/0012-scripts-sbom-add-SPDX-build-graph.patch \
+    file://6.12/0013-scripts-sbom-add-unit-tests-for-command-parsers.patch=
 \
+    file://6.12/0014-scripts-sbom-add-unit-tests-for-SPDX-License-Identif.=
patch \
+    file://6.12/0015-Makefile-sbom-ignore-unsupported-commands.patch \
+"
+
+KERNEL_SBOM_SUPPORT =3D "1"
--=20
2.47.3

