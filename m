Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=FjMZ1UkC;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PVIkB9LtPcIUV9dy6DOm09wxZzUCJAvQ8SzqqfzwdPaHeKCW3gSk8IrwvrTFtNHr/jOIbpB0hdss3TnvoxFaCRPvQ9abd9XB9gRMlZ/epD/sKfs3Edsi8UhZExvnObZQ32cjEbcx9wb76YeVIaoHWriwnix7Ub0o2uLDVV16zbXKoMQPWmK6HfuQmGcFU2uOLK50qh/6dE1GPO7QKo3PeR0zz46/59EiO1vKPmoUX40ba2FE828z24o4iqJbtLXR5Amo3KGr6MJ4skWwutRbYA14AujJyfsN9YDzNNpiUmA8iY3mMWHoOWyFt6AUdF1F1gRhQMi+rsH6iDcqZww+JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fY/CWXDLj1olh6zqONKHJ4HiaDDxBxkb12AdPztaAWc=;
 b=N47Q2WfqpIrDLmBJslEPTZJeL3L0VSh+qvCBU7LCtYxgwy3DK+SVC8vPXxTok0h5HsV8FG7JAM7PxaAhtFNyxYJpeqIRLV0ctxb5m/nQruPGERxuzOx/jCjVTDY+oPvNhckd7JJi9VDO7f+pXt5i81F0Er6O7bAAQmKNs8y4e3dvUXEQKnamJ5H+3GmQUCgC170YdRGuRrp+cKHeJPUeyBL10umJwB/bAVoNBG2UzYGNFF7quGR+smmNQYu4wqoA3TszLBZqNMEZr6X6KEFpc/rY0IiOBhEsXraylJyebAGmTzHeskwzntovV4rlAlpp3QZmBzDeIi+hGgaTdrRTZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fY/CWXDLj1olh6zqONKHJ4HiaDDxBxkb12AdPztaAWc=;
 b=FjMZ1UkCJX/LTLGWtrlI/1RwM8zYKVhGvoKczk93oeZM/sCGQ/KReRiSDkXKRq2XcMhqmdENpX2SEDZVcqFJ5L06lAbExNsFaSYV5O5hSTAPL5qrm34C3pmy46wwSimTmLE0Oe97dBQ1sXli8mVPV0mzmLaFushr+ymQoZr+7lki/zufiPcA8aK2eWR+vCtUlZYaFLFXFYCHgBcxBWWGEqq/ef1r6fFiRys9SJYqMGeSdx9Zf1YlRitbIT/StTiUuD49iF96CFbZW5ZH1mbrdiap4xV9Cq9znwBayF3VDnwyIbFAOk97oyxVSqI1Bu6oCcmUjPXzoGvekZqnbiywbA==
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
Subject: [cip-dev][isar-cip-core][PATCH v2 06/10] tests/templates: install packages non-interactively
Date: Tue,  1 Dec 2026 15:15:48 +0100
Message-ID: <20261201141553.379881-7-quirin.gylstorff@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: 785ff710-0af9-476e-343c-08df4fb5a1b3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|55112099003|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: L1n12x2MCbqkhFN7U/1KKNl7JkBmulNsrZ8ZkkXEXwP7XifcqYu4mdI4nVL52ALaA1kL71gqcgZdmZs/eh3BB0d4U56pt+1jMhbDg8XWxoAJ4ZK/R5QIrbapL6NaQZ79r7/6mJQQbYpQObXzjEKfzCdrXafoyAZGbK5BTX5dio/DB3AJN5YhFw1uDnO8Y8J4PPxsSZgLzBglUTvosZte1gTpOz4O2DtgBXaPu/IAe6n77zyUBRhPtlNkmZXrJMA7y/5y6nYWavzyPVmBrFJRUG/utaqRpLL3z/zze5JrQHiHCP5oOQPlzANpVnMP+evqhQcgnomUkyVa6Ty6m2TWxMqwH9VayNfzpwg8juODx1Z4NhsUKy/nMSgrLfU9LLR6NvlMqWEq41lxO8+yK5x6pToTbn1kIlVLKeJa5J9buKAdZeUL1SmSDhJ8/Pz8xdZ4/ogAbBXcGI15/ktXzXtIsNBjlpdQJ4eBlwjBdkrct+dld8RVu//rKfSw+oFlW4NnzZbKQUlg6OQNaM1LZ+jtvxUlij3BqziY6l3ZAojs7gWtY6zbKgDXRrNCxQwjbfGcxaCg8eTmMk6iRgO2vVn4MGUvfkuaw6efN0AaUiWpqEYQsT61foeu30s+egivSOYvKrNVbd0tDxR1KXyqjBewP1sszQ76U39N0cBogNq2UBs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?knn/o9Hie+XeojiwJP0LwNY9xfiHyVA6+FkVyHGO40pkVzQ2cNwJHOSjDmIn?=
 =?us-ascii?Q?LGjRmBt7ef/56QyONgs/4dBT0yrN013PtazmYCd1JY33X0ROZfhWWt8BUY50?=
 =?us-ascii?Q?4v+M/VmC6efRZlt3Owq2C7za+lR0G4m36Xm7UXvacmsXIOa0wERiG6QF2BYL?=
 =?us-ascii?Q?ktu1XzvlRLvWPFCddZ9il5WZWfcqR3jVr9epV+mDVjNEoXWZhN9VlywMdhTf?=
 =?us-ascii?Q?4aad8d3Ib004qhroOTJkeOcqYatJkHrHIJBI1mKuGS6y17KPWWSpmEw2bEM8?=
 =?us-ascii?Q?ywO2jykoR3xOKIF/uHZkyeOoE3pweYXc7i2oxU6LTPHroQX4wgvlK/UdrdmQ?=
 =?us-ascii?Q?bWx+ktk/KTKiLYomSXMfwjS+LdFp3nT6Sr/ixz7ERVSXiA/VGwlGW+IDfAac?=
 =?us-ascii?Q?GRliHfUzyXo/HPEZyOWn653IGkfXLQ16WEvt2eprGcicpq2oey/PbfYvI/Tu?=
 =?us-ascii?Q?tPLQBf7hpIYINs0iDmsNwzm/6geHIu0qCpEV6HgwOX4efQz6+AdfBOSWSwnN?=
 =?us-ascii?Q?QLeV90G2wx6vjTf/5yv+N1q53iO5xjNvCSAYtlqtKtjmPeM8DYDhinLn+rPA?=
 =?us-ascii?Q?lqE3kWK2rLP90yg+G9cEAY+J7jTq0jH6F7s98J92j5tR+tuu3AkKFxAZSZj6?=
 =?us-ascii?Q?FFM/7AQWZRe8fWl92d74k83ZGxcpzaV76BNTCn8SFg7oLjVk57NJ+GU/SSpw?=
 =?us-ascii?Q?NyjGXXm74AFtm2xQaqiu4cpSbWs2Agt8Y8wvQQnkWTg4uVy+Zae0kBXUwC6Y?=
 =?us-ascii?Q?TV0lBvCrTnneIC1kudl3QS138N5alja9MhgGVGtTzc4G22RbpRMPZk9Gb6y0?=
 =?us-ascii?Q?a2pP6PmORLeRAQJIR6RqNKtFPL3+LTu93nJqskFEBtQvEpQC4kfPgBG1ZlOD?=
 =?us-ascii?Q?5P4zkdv/Il0hlABNS7+sCuY0EM9ukTbbDX0EQhat7F0c9hWQiIuXrdGXWYGj?=
 =?us-ascii?Q?x2gh90BHW66fNKjmzT8KLGz5EPEn5BlfsdM2B9YfJYAAwHuL7i4Qp0aFe2yL?=
 =?us-ascii?Q?i9SI4Ob9rerCc3isRAziOIVDkMYT6A98EiRmz7kJTEFXdNdd7wIUpSvlZUZo?=
 =?us-ascii?Q?ZiJP5la84oH94eCLoXpRAwncEfhHWyVAHC6xLuT8DMMQfUtWV0zHU46t2Rs5?=
 =?us-ascii?Q?x4GAByj1Uyw8cAtOx4UIKHIG0gQKzwpBVB8vEEmFWkiIGGMt4lxvHPGd8CeA?=
 =?us-ascii?Q?QyESvr8isHO4iDCW00xsYLymDEZ/4R34d7Ks4h1/FrOvRBwDforCtdXQm/pJ?=
 =?us-ascii?Q?xNa4KVWZBFvVpCpxb5N9+hL/VRvfICQpxD9jIddie/zVf4TJxFjAoj2VYfMb?=
 =?us-ascii?Q?hrYxCO/6yD3g+57FUkI8lyd2yWO7lHriog59fBKMUDP9irZ9j7yzlZkJnfuz?=
 =?us-ascii?Q?MpS4hnUl8LbztAuFGVa1pWgJf+FvdGihhzpToqaR7L8CanvCCXp0DbvL/N0J?=
 =?us-ascii?Q?Fax8C1sTIyA13HZK0LlZHnnxBUn0btH7fFLc5aUZZmMuEZxJxAQ86/S9ohX3?=
 =?us-ascii?Q?6lTPkSuF/8DWpg6KFrYH+wy8khapkjetyEEW1ZtJ5qG6GXwoc682oh2OeBLr?=
 =?us-ascii?Q?OVm2HxHfBIAryvsaj18Gpj6KhqCv65xrmcH5hxSJ9NcfhvJTyTLdLawouzIV?=
 =?us-ascii?Q?j9AShVvgcfJdiMyJ8BlezIstNQ4es6WIAG1FiZ13E7GubCoZAxRk29DC6dK7?=
 =?us-ascii?Q?l7jeb/GnJywPhIKCmjt5imsclFy/q+bDnDlxBpYEOXkm+jDvt6ZK/5ns/rxI?=
 =?us-ascii?Q?Y34DOw9zrVFsCEMJFc7dxxTcoe66xms=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 785ff710-0af9-476e-343c-08df4fb5a1b3
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:03.1644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7WBXARr25g5LWUKVB9k0JBILEvPtO8aULAyr4/rlixtvW3yf82eT8PNRLdbgA1bcS4pe6QV4aTbD2mT/7MyeIV/F5A33hTQFStDlGDCofF0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25261
Content-Type: text/plain; charset="utf-8"

The negative secure boot tests install fdisk, guestfish and sbsigntool
on the LAVA worker with 'apt install'. apt warns that its command line
interface is not stable, and a package that asks a debconf question
would block the job until it times out.

Use 'DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y' instead.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 tests/templates/secureboot_corrupt_rootfs_steps.yml      | 2 +-
 tests/templates/secureboot_unsigned_bootloader_steps.yml | 2 +-
 tests/templates/secureboot_unsigned_kernel_steps.yml     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tests/templates/secureboot_corrupt_rootfs_steps.yml b/tests/te=
mplates/secureboot_corrupt_rootfs_steps.yml
index 5c47b306..bee40cde 100644
--- a/tests/templates/secureboot_corrupt_rootfs_steps.yml
+++ b/tests/templates/secureboot_corrupt_rootfs_steps.yml
@@ -2,7 +2,7 @@
 # SPDX-License-Identifier: MIT
 #
           - "apt-get update"
-          - "apt install -y fdisk"
+          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y fdisk"
           - "rootfs_start_sector=3D$(fdisk -l -o Name,Start cip-core-image=
-security-cip-core-#distribution#-#architecture#.wic | awk -v name=3Dsystem=
a '$0 ~ name {print $2}')"
           - "rootfs_start=3D$((${rootfs_start_sector} * 512))"
           # The value 96 is squashfs superblock header size, so skip heade=
r and corrupt the data after that.
diff --git a/tests/templates/secureboot_unsigned_bootloader_steps.yml b/tes=
ts/templates/secureboot_unsigned_bootloader_steps.yml
index f4f4043a..a7897cb5 100644
--- a/tests/templates/secureboot_unsigned_bootloader_steps.yml
+++ b/tests/templates/secureboot_unsigned_bootloader_steps.yml
@@ -2,7 +2,7 @@
 # SPDX-License-Identifier: MIT
 #
           - "apt-get update"
-          - "apt install --yes guestfish sbsigntool"
+          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish=
 sbsigntool"
           - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda1 / : copy-out /EFI/BOOT/bootx64.=
efi ."
           - "sbverify --list bootx64.efi"
           - "sbattach --remove bootx64.efi"
diff --git a/tests/templates/secureboot_unsigned_kernel_steps.yml b/tests/t=
emplates/secureboot_unsigned_kernel_steps.yml
index 6ab334a1..ebc02b1f 100644
--- a/tests/templates/secureboot_unsigned_kernel_steps.yml
+++ b/tests/templates/secureboot_unsigned_kernel_steps.yml
@@ -2,7 +2,7 @@
 # SPDX-License-Identifier: MIT
 #
           - "apt-get update"
-          - "apt install --yes guestfish sbsigntool"
+          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish=
 sbsigntool"
           - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda2 / : copy-out /linux.efi ."
           - "sbverify --list linux.efi"
           - "sbattach --remove linux.efi"
--=20
2.56.0

