Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.26])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98260.1797334911931240800
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 03:41:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=db+/bGWy;
 spf=pass (domain: siemens.com, ip: 40.107.130.26, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U+/QMPb/iQ17/sQS/tiXkobKYi5gOzXHMDOqcYlveTrkRjpsPedJ63tbdDpLYw3btjKwaluLVE/eQcoQq2TsscohlEATTF54hmayYDNDKaSIXyHL/p8souWjpVZxFBsVhguoZzXNplEyfrdpUl87AReAkfZdxfFSKEEMxF73J8iO6/g5Do5iXg9oCyG+D1pMjVII5g1QTBHek/mEeuM9g3d5lqszgNBGuqxHYWppVFEjZCaBxLX5CHy1d1eqKgBcXqn79yMLS3N4l5cFerJ2ogKlQPDsn1qne7W08yvqjjchh9274utzuKY1VH1lFFovZ9wYq7kLNDFiQz3IeT7xNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ho90Ej8fTKlVzMh1z9cO5MZSRiQrVTDRGEB0yBM59U=;
 b=pAKnfyP35DMlCM/dJCL3yPoijCIkbJjLzMP1albr42LckKyxH/mQRDgWUqvF7WBjFaf3k7svBsI1q5NmKF0lqISbmXw5j14aGvD+f2e9WqXB8F4PNuj5us4yWUxYr4chaDjux720Myd5lQXPJrc5z8nOaVlSeK48jP7ymnVooR2ghakN6ZKkKlMP7uBlB+Qd+6RIYKuy1cdqAfwXtuLxMiKqcRolJ7U0zzc+ZGrVTzdHtdIP3Mk/DPO86nnkzcsUWzx1dtXG0oaZBcyq8pdPEBlghW5YvFbkr38wzJW79un5yGO51HbZE4kmQjoHlv8xkBlfZOyv6BuBeCQjnPMbbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ho90Ej8fTKlVzMh1z9cO5MZSRiQrVTDRGEB0yBM59U=;
 b=db+/bGWyDuzBkAqJ8iXtnJD8fpIixQY7RKssfNOE1TSeaAfWOhfMtUS9Qt2GeTgbu/byC3JPO9L1F0dx2x34JkocchwE5IctpoUl4oDgFaVi4YfR4GLnVdtAmbXZnhe1oOpZq/XHX6Bn65d2QHJM0+HWiE+6rOCuaHv5Ed/g9nl2nZ8H2XOi1wWhz1Z2vSBIJcpbwOPVz4zMv1LIe1u1R2rWbaBkB6ZBb6Npj2eYqCiOTdff83lq5q80ECYrkGKNfieLaMJT22d6qE4Lg4wMvqVTAV6lot83isN0u4+8PMidaORw567+bCtMqQXWWc/e5lJnF/hR2c22qXz8OUWyFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by DU0PR10MB6631.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 11:41:47 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:41:46 +0000
From: Christoph Steiger <christoph.steiger@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	asmadeus@codewreck.org,
	felix.moessbauer@siemens.com,
	quirin.gylstorff@siemens.com,
	Christoph Steiger <christoph.steiger@siemens.com>
Subject: [RFC PATCH 0/4] Kernel SBOM based CVE triage
Date: Tue, 15 Dec 2026 12:41:26 +0100
Message-ID: <20261215114130.455776-1-christoph.steiger@siemens.com>
X-Mailer: git-send-email 2.47.3
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0383.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::6) To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|DU0PR10MB6631:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bdfed5f-44d2-4fa3-923f-a3530a1e2669
request-id: 9462c2cf-6476-4834-377d-08df5aa06633
X-MS-Office365-Filtering-Correlation-Id: 9462c2cf-6476-4834-377d-08df5aa06633
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|55112099003|261026140227099003|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 3HZNfbZAYt2Y1/b4dPmN0bQT6xoFoByoKn+787Z4yIFEQjJAhLa3lOlFs4JGVuxCaqjmTxl9pE2w82sF3eWL7KxLaKGC6bRZEGznhcVbzUwaO/vvdDBt9HFlMNEaFrdaTeNoV0FHNs6PQ+gvwLtn9ieowDm7q3iy9AcJ9mJP7c/hbLjJ+zVhBD0dlejPW2AAraNSQ7pDft3U3sFRZDQOdEFjspfqnfWwGt7tUCUfSRkX3LluiQS92Z1Q07SyhIayrpsvqNrfO6f9IR3+9QO1uR2ZqpCM+/lEQMKb64nxcS/CGWSriYaGgvnZKzWgnUplH+vr1LTDDk7THVrESMZNUohKuWJXGNjim2YI70Z/haBIccPANaQC9Kwa2ValPqcaWQcq+0n3rGX5qW//lDSijjRn5ojYPtQqJFYHSlIJO6DaMB5DVJ0L9Ep6RLAfwa9uzleL/7Ch6oFXSLu4TwbwcVuSe8GIt/tdfCk54hD3j8x/9Q/V/XnrjGSbTdbYnpn8sdEcbcxuk6JxzuKafsGWS1ebACLegLb/v0KGyYhpgUvzO8QjQmN6HKJyst1gw6iovLsGVKbv+KdrQhU7eOfwsOpXDPoCEAKEnHBTXupBDSwahxVju1/+GnTG61f3V0u5
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(55112099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XbP7JQ+9Jjsd8ldDjGCIk/6w2YRsR0YaaRcQzULkj1wClzMRDAOXEXNJ6dsX?=
 =?us-ascii?Q?SNLuB0dqK9cUqKy5Uczpi7FATyUiNfstlfJnbC5cbiL07DcLmGjdDVToH8qq?=
 =?us-ascii?Q?yhF3NX+76nibdNbpj2yDlUsNLrbJ/CxfKB3ux9+Xd8AKovzIwJ4sqgQbcQrv?=
 =?us-ascii?Q?SBVGbELlwanjYFQ61B4kzAcES7AzbelZepvjq0AVTFf5CnRnrwc70NiwgXKP?=
 =?us-ascii?Q?GgDtWXOkHMN51LGLQ+xL8Cu41q66+esEvFHiR1C4Kq7/cuDDvp8f1sn42/SM?=
 =?us-ascii?Q?Tc+TmYT94Vy5by0mlfZM2S5oC8UW7BFm1+kGFF9J/B8KNGOFLMuCnSnJUxel?=
 =?us-ascii?Q?EFjmyoNFPe0fpVM8rxTZtvolBwS89KDUS/xaZt6skzjGpTz3K5NlyVP/p+gz?=
 =?us-ascii?Q?Onr90SFHjcjJt0lBcNVAsbNG1VdkqK1TUtmZzJ4F/Jq9CNYLLrT9Liartbps?=
 =?us-ascii?Q?0vFxcSyK0LMIhqanKHuglCNFflf0Xsl8jftWHT3LrezQCkFzENWmtHx/OZlG?=
 =?us-ascii?Q?qOHNPM66YzVDEIdGLc1XTOUqSJ8NAjl34k+YQ8lKHb2ir3m7U3xu4hu+pRBT?=
 =?us-ascii?Q?P+qjwvlbsWoGK6yzyKVUCn5WwSzRrNXnoFvvdv5cclCOwGSm+hm1J3kQWWM6?=
 =?us-ascii?Q?xDomQRiErk4O0dN0+U3CkdWFIJPxB9Xx+CTjz+Ea51HZQj/cdNWJT3eZyvWf?=
 =?us-ascii?Q?MWr8vMMvHRhTNEecFiSlexdEAZXoc6TCSfF381jmZ+YHI5d7VGb79YdPKfzp?=
 =?us-ascii?Q?tc514dCy2L1AF5Jzok1wZ6Bqt6ilP9ygagAzukWUl9upS7k9ZkNjvsn+GvUr?=
 =?us-ascii?Q?XQe3tmeEoupkhHCAAH67hAXoF3brCUVRycHrwcLj+hnkbd7vVeXqANeXUVCC?=
 =?us-ascii?Q?9Bd6avaEuwfBW4dAZx/gX0pCDFOAEu78fZKMsZj1AFFX6TSmkIViQx8kaYiN?=
 =?us-ascii?Q?zI//DzMtUaxa30kM6SWa9jhCxQCGODkXZRFl8kF3WEbAvsgfGPuyZhWwbD4j?=
 =?us-ascii?Q?k9WObzl3g1WI3CLv0JASTzI1XZGQf2IWEC65v4TK8UH63r2wIuXizaKfPG8O?=
 =?us-ascii?Q?PBazbqHIX9AQX2GBUVx7cWCUKk718bUJo+ukw2Bx3fVsCmrI4J4zJ8xmh64Q?=
 =?us-ascii?Q?PVgDNMnTWJRlK7Rcxc2EFR+Y95RTV5xbLnzlxkZy/F1/W/Zt5i6L4cliP51r?=
 =?us-ascii?Q?3Pp2fHs+7yphNcGyRC6E5VyDFpYYA7lzWGEAywGjLsKFIP4Qau9dBI79ArVI?=
 =?us-ascii?Q?Dl2odV7hylbc4ffVkApSzURWmpeUYwyw+UtwteOvfgbgpwUaRxMfD0YGXcFY?=
 =?us-ascii?Q?l+bgS8NSJKZ0om5q2dxsOZtIvb9oBJhxujijG8z1dh2nyf5XFIy8pEZZ7moR?=
 =?us-ascii?Q?WbENqt/7SnSWNCws1d4l56zgH823oiH/ug0rFX6zKg076gq9/SGh4+7OHuW6?=
 =?us-ascii?Q?iW020qU+upSa+dhVChNESg76/5Chs8gVc/pFbcNFJqpd80CDDKotM/Lfe+JW?=
 =?us-ascii?Q?fO6ASRKd29tjQcv3B2afYdn/4n/cijpXu2xNRK/YRy84odDO6aGxvmxEqTh5?=
 =?us-ascii?Q?IEbZOBttXQowAguBX4V/Ev+kfRJjrsBAboL8qQFG3ckCODQaEzkZE+M/TNyh?=
 =?us-ascii?Q?Yz/Wwlif9beELk4WQduQCaEtkUt2AOpGeZNyms7TDlMuRkn5Z5eHk9a8DUJw?=
 =?us-ascii?Q?RSMpusiMUojbPtuTkzk/CJLsSyLC8LckJsCxrAKYyDNA0QQWxi8C3o/Miaso?=
 =?us-ascii?Q?0BbF2XO8cH7454tifSkXqJVubwOG1w8=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9462c2cf-6476-4834-377d-08df5aa06633
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:41:46.7695
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B5McbRyAxNDJG7/ZSgBLF7ErTu/VTXTnysATMHyxNuXjojHwTaQGCkwdxRZ1sDpHvLoHrCDd4DYg7hRcc77l9/wlAPifLRfEgRlcngBupyo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6631
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 11:41:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25400
Content-Type: text/plain; charset="utf-8"

This is a PoC implementation for kernel SBOM based triaging of kernel
vulnerabilities.

Patch 1 to 3 add kernel SBOM generation to the 6.12.120-cip37 kernel.
The backported series from the kernel should apply to all 6.12.y-cip
kernels.

Patch 4 adds a simple script that checks all vulnerabilities from the
kernel security teams vulns repository [1]. We use it instead of the
cip-kernel-sec issues because they do not contain affected file
information currently, and the triaging is based on them. This has the
effect that we miss some information regarding already fixed issues for
CIP kernels. Not so bad for the 6.12 kernel, but older ones should have
some false positives because of it.

There is another shortcoming that is also especially relevant for older
kernels, like 4.19: the affected files in the kernel CVEs always refer
to the filenames at the time of the fix, which might be different from
what we have in the kernel SBOM. This leads to false negatives, which
means we classify the vulnerability as not affecting us, even though
they actually affects us. Very bad. I ran some tests against the current
6.12.y-cip head and the 4.19.y-cip head, checking how many CVEs would be
affected by this. For 6.12 we would get around 0.5% (27/5403) false
negatives, but for 4.19 already 5.6% (143/2535). This was run for
all 2026 CVEs as of yesterday.

Felix and I did some brainstorming on how to solve this, and we see two
ways:

1. Provide a list of all files of the analyzed kernel additionally to
   the SBOM. Then we could simply check if the file mentioned in the=20
   vulnerability exists at all in our current tree, and if it does not
   we assume we are affected by it. This is conservative, but would
   remove all false negatives.
2. Track renames in the kernel tree to figure out which file is actually
   affected. This is harder to do, and would be based on heuristics in git.
   The actual breaking code might also not stay in the same files during
   renames. But we would not have to assume that we are affected by all
   vulnerabilities where file names changed.

Both of these approaches would require some sort of database that could
be statically generated for every CIP kernel release, since we do not
want to pull in the actual kernel with its history. These databases
could be generated and provided by CIP, or external services. Triaging
would then require the kernel SBOM, the database for the CIP kernel
release that you use, and a script like the one I provided here.

Let me know what you think about the generaly approach and your thoughts
about the problems I outlined here.

[1] https://git.kernel.org/pub/scm/linux/security/vulns.git
  =20
Christoph Steiger (4):
  Add kernel SBOM support in isar
  kernel: add kernel SBOM series backported for 6.12-cip kernels
  linux-cip: enable kernel SBOMs for linux-cip 6.12.120-cip37
  scripts: add SBOM cve check script

 kas-cip.yml                                   |    6 +-
 ...-kernel-add-support-for-kernel-SBOMs.patch |  190 +++
 ...bom-integrate-script-in-make-process.patch |  129 ++
 ...0002-scripts-sbom-setup-sbom-logging.patch |  221 ++++
 ...003-scripts-sbom-add-command-parsers.patch | 1069 +++++++++++++++++
 ...cripts-sbom-add-cmd-graph-generation.patch |  749 ++++++++++++
 ...-additional-dependency-sources-for-c.patch |  245 ++++
 .../0006-scripts-sbom-add-SPDX-classes.patch  |  458 +++++++
 ...ripts-sbom-add-JSON-LD-serialization.patch |  352 ++++++
 ...cripts-sbom-add-shared-SPDX-elements.patch |  134 +++
 ...9-scripts-sbom-collect-file-metadata.patch |  364 ++++++
 ...0-scripts-sbom-add-SPDX-output-graph.patch |  369 ++++++
 ...1-scripts-sbom-add-SPDX-source-graph.patch |  185 +++
 ...12-scripts-sbom-add-SPDX-build-graph.patch |  389 ++++++
 ...m-add-unit-tests-for-command-parsers.patch |  481 ++++++++
 ...-unit-tests-for-SPDX-License-Identif.patch |   69 ++
 ...ile-sbom-ignore-unsupported-commands.patch |   25 +
 .../linux/linux-cip_6.12.120-cip37.bb         |    1 +
 recipes-kernel/linux/sbom-6.12.inc            |   25 +
 scripts/sbom/check_sbom_cves.py               |  252 ++++
 20 files changed, 5712 insertions(+), 1 deletion(-)
 create mode 100644 patches/isar/0001-kernel-add-support-for-kernel-SBOMs.p=
atch
 create mode 100644 recipes-kernel/linux/files/6.12/0001-scripts-sbom-integ=
rate-script-in-make-process.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0002-scripts-sbom-setup=
-sbom-logging.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0003-scripts-sbom-add-c=
ommand-parsers.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0004-scripts-sbom-add-c=
md-graph-generation.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0005-scripts-sbom-add-a=
dditional-dependency-sources-for-c.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0006-scripts-sbom-add-S=
PDX-classes.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0007-scripts-sbom-add-J=
SON-LD-serialization.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0008-scripts-sbom-add-s=
hared-SPDX-elements.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0009-scripts-sbom-colle=
ct-file-metadata.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0010-scripts-sbom-add-S=
PDX-output-graph.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0011-scripts-sbom-add-S=
PDX-source-graph.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0012-scripts-sbom-add-S=
PDX-build-graph.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0013-scripts-sbom-add-u=
nit-tests-for-command-parsers.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0014-scripts-sbom-add-u=
nit-tests-for-SPDX-License-Identif.patch
 create mode 100644 recipes-kernel/linux/files/6.12/0015-Makefile-sbom-igno=
re-unsupported-commands.patch
 create mode 100644 recipes-kernel/linux/sbom-6.12.inc
 create mode 100755 scripts/sbom/check_sbom_cves.py

--=20
2.47.3

