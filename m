Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.71])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8280.1797591943985262210
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:05:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=xxylyTno;
 spf=pass (domain: siemens.com, ip: 52.101.69.71, mailfrom: felix.moessbauer@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fq7MlDweOKUz4S6vZnIFgnYprdFtQUsbPd+f8N9tEeKgpqY/oZGpoVVsDQJENtQbWX/W5tcPO2VrOkMXm4cwxsjqaqGLlF+2KqXGouPnu4Bf/SnBxdILjtf2Eykgq2Hfvt+CT1+UyWy6hOZxHCkv/Xs4VvyhbemeE4HtEesYd2+f1ZriD8IUSbrhTnydxjlk3ZkB+YQ2MJTikF+Qf6Q9TZ9fEmMnnT2OVua3mi5Oid1jGEIUgnPYwNiuiRf+gYZeeV0z/IfSfvEZPsExAq2Rxce9Xmr/P/Ige2wBfft7OcXWv0mnfhzR7ySWROXdvGZMqhYr0YWV06jYvAaOoNndIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GVeEoSR70Cns86dqpL4iuM/mqwf5IxiY8XwTii3BWmc=;
 b=tk7XrHVhnx+ixCcus6243HBl6w2w1Kdd8Nb0aGDeMVBizcMw8TbcwBnbfeGR+Wa4VxUacqCHhVsQe4qE01GejgTgiVNpLSbQsABouuDlOiZej3M4JH4ga+VNkH4nYSV044WymZudHOh9957sDKxAtN6J+dFTItZO4aYLXejuTYhdFOHwn5eSz1aDifJ6xizQwzd5ZN5D9UM1fvFBMB7ymz6YvZ4mK8aAGwR5mTrNyOKIik7cG2Jq7WPLG09EohaxO6pUk8iyfHwW6YD54AZzNZSWPfSReFh1ZPMMWv2zqVgPYTuhU9mgSAPJfB3PCFeEJRBO7jeB3ZuG9NnrGf21Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GVeEoSR70Cns86dqpL4iuM/mqwf5IxiY8XwTii3BWmc=;
 b=xxylyTnoZQH6VvS3F2U3J9avOYKX7nwPXWhxKk1bJfVy3lWdmx7ggQEJPDdl1hW2Hah9luIYn8wkFQ2O0GY3iy4y55AYBlOYI6tPQ0FvXUD1BsPfhQQMINb/XUYmxDSaOpv/Vy9KwWN0RoNREb8mBrW9zyyvxb3+shsjH9WxuI/fNMF0bjkZpnYdxBJdernxI+IUhW44np1GyOi2u7+QFSxMNPlmPPpBG9pu8fczTMR53ifQnmNKtruPFc4b/ew11M7zrlJC8mxoDXebQV9bmY8fepgVpxGAhe8Sgur2AZxDSUY/KBwUMJKtpeeoHkiHUIdJ/1pk/P8YcOL1ifOYlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by VI0PR10MB9351.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 11:05:40 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:05:40 +0000
From: Felix Moessbauer <felix.moessbauer@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	quirin.gylstorff@siemens.com,
	Felix Moessbauer <felix.moessbauer@siemens.com>
Subject: [isar-cip-core][PATCH 1/2] efibootguard: only patch control file on buster
Date: Fri, 18 Dec 2026 12:05:32 +0100
Message-ID: <20261218110533.807704-1-felix.moessbauer@siemens.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0303.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::16) To AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::10)
Return-Path: felix.moessbauer@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR10MB3956:EE_|VI0PR10MB9351:EE_
X-MS-PublicTrafficType: Email
client-request-id: a619511f-8710-46c1-84ce-3cadf8d91f94
request-id: 8ad10e82-0898-4900-6efd-08df5cf6da0e
X-MS-Office365-Filtering-Correlation-Id: 8ad10e82-0898-4900-6efd-08df5cf6da0e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|376014|366016|23010399003|1800799024|11063799006|56012099006|12006099003|261009223027099003|3023799007|55112099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261026121527099003|261021121427099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 3utcIJjDTIw3ufiIHu0TfIhXyMiEM73kxaWRvnw1r7wYOeDzAsKijRFWMrX4bDSsEIxuAa7j9sQxFfI5eRh1sJ5bFwsEUDqUQLxatpLhlnpXKHITt/NL2dxa38xlMOeifkdyNLqrKXU7FezkJcxW13wo+hEkNPkfJg6OpMkf/qZiuTnb4FP0msnsgmpgkmLHrWDbxTfcFLPVGtAe5KH1WCa03BiO4mx2XKze6/An+97MFftBtLEF2tyEXTNCBfC12XQx9rVdUegSZQ9QTjCuqY5OccOT8LT4n3hvF7hTj/WTnkkBXv5JaQqO4rSFvtHNl4p8Ecep2vZF013RV6f+a1TZ7JgChX2GyhgYZQyYXg/Z3HtosMMIUNFal0V8wlJtNXp7qTrhb4PGn1PZxH4L68k9gMvwE+PYx4ZgyStfRswwG3rrx1vCWASo1PJ0X+LrsE4uWPnes1hydB/Db7koMG61Iodw5SekCG29gvK7asvRkm4L05X4SQmd1HRLWNpN8lHsmwry5mcnpU5ruDtXYxa8ehiseBoVmKl1QW8K4n4/k6rVBu5/3rQOGc1gWHfxnQh7FZeEFRoHCYbs/tg3AFRGaVLffrIiBE4J/L6HSii02MLdk3bStRTBjdbFy9su
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(12006099003)(261009223027099003)(3023799007)(55112099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?anQGlv4oCrOoKJKHMM/QFyba5VZzv805MwsN63lTj5uge4xe3F4uFnhHSO8x?=
 =?us-ascii?Q?B/y9HI/EMAHJ5IIozVxS4bU47hckxc5P873PYJuAi4fHA+d6IoJdY3AFeQze?=
 =?us-ascii?Q?sxR7CBjy99PCp9ayzVKz138zO8RKhNIh1Ct3g65TT77aNE5ZSlou4IlFBHY3?=
 =?us-ascii?Q?NRflFRteBBdtg0uveU7Ew34EmmKLF8EBc/H3ruF5L2tj+L+irXXYt4aqivZe?=
 =?us-ascii?Q?po2tZKA1SEE7bBCdvwnvtZJghBcbza/cC2RjYHgseObkIOxOF+ncH3t1uk7I?=
 =?us-ascii?Q?reehWqbEvUTdZArI5J9sYp+linxL69lZS0EBze0bjDo5+0ar3IVNqL6+iwum?=
 =?us-ascii?Q?WZvRsI8a5TwcWbU9KO+Y68V30//zRxqmcvsiDINnypekCJzGd/dwWCqh6XSa?=
 =?us-ascii?Q?iiGc/HHv0vsWueCfLE9++VgCRwHTeTON3PSV02lG+O/VLgsI+5wJRpVKd2Ia?=
 =?us-ascii?Q?YmyeYLgve+aKq//G52PDNxOASLjmEv9vOrMZckLJfESI5LW9wd0U71W26oQC?=
 =?us-ascii?Q?PHLBtKiMYSnwM3kiZjynvIng5NtI30WGiUioNiChtJC8R25JQRc5FKa7rd5r?=
 =?us-ascii?Q?BvL+wv8grXGmVB+Rsw6R56YjK1o92CmVbJvvlYIad017ncWqvJTrqnjUDTZJ?=
 =?us-ascii?Q?sXfdUTRm8+EPHCpQHFzo3pCFklyfnjjZE0s4PsRevN2FoPdUZ9clTx1rePaQ?=
 =?us-ascii?Q?rIaDzQAbOUXH5EG8/bw7KIo4MrNUxhQryXqRZdonHfQxIVCbygYNmlzsh5sr?=
 =?us-ascii?Q?KB/yhI6Ou65c/qtpbioRaPDwuNgCuLoiAVpCnJuJ1tTJD7Fkr6Ps539Qcf76?=
 =?us-ascii?Q?ofrVPo4K1MTJSMvEhDYo33R+4rx8PrkC3gKtSYM4PwVF2Wq243ZA3MK2B5De?=
 =?us-ascii?Q?xdltjsPOiEHfl0DloQ5xoPd0GBDNkJ9TTUxT9A3rsgBftU5THNesa5xjik6B?=
 =?us-ascii?Q?Khw5oZPvKrKX1c3q2pOZx0bqydMm24TJkiGEtH1XNpHvpUhckcYgYdR5qhrB?=
 =?us-ascii?Q?7+t+90abAydgzd0gURHRL/OzfqlrBhoGM6f7hsamtKVnXCVwT5sBkvp6J1V2?=
 =?us-ascii?Q?pVX/UJSQbidy0gOESCfPyh0nW++f+Y0DG8jhGedISlJ67j+I+6sNyBMx1LEn?=
 =?us-ascii?Q?iB2AwL3P8HwaP8r04PfHTqAWzvNpSFPckBEJ8WuBYb2R6mlMNPe7r9CscppI?=
 =?us-ascii?Q?ur4+0wWhp7de8bfkWizkBHtGH/3k5u0I7JxEuexiJ15VYhoHEz/OFi8odHSh?=
 =?us-ascii?Q?pAAbWk2+NzGc4AClSU7TIj2XH1RmerqhdaAtbV7waEIAF5VpTLkUAWETCo8w?=
 =?us-ascii?Q?ZVn1GblaDrd3CpYNAAxn2iZZptILu2dz2IiVd3X3fiovvv2YKRJPtwiJyDm7?=
 =?us-ascii?Q?u5bGqNuQaFhgS9jpp/gDydPAYmbhZErYWIKMbo3WF5zt6vY+mY/dOvswYO55?=
 =?us-ascii?Q?tyhkCoAZKS1rtB1AMCyqT0TpPu20vyPwDIoMzq2/pvGnT5XjRcYzht02FZHE?=
 =?us-ascii?Q?18oUd0jOP2QDCZ21VHejmtL3+U1n6IJCPJ26iImw+eism21V5K29T5yIYbqn?=
 =?us-ascii?Q?Ri0RFmrsziLCTxgLNEIvgULLNWHxyeOQWoBx8Rn/WI9xUA1EGoFH89JJQZc3?=
 =?us-ascii?Q?Go90p6fjbLvl5d11CKNzinviOE3+Cz52w1tyj8Y6mvyY4pbx4J8TZE95kBdk?=
 =?us-ascii?Q?ECeb0R8/52P+WztfA0aaefw+91RjetVarjwxuKKA5tGeGrj/J8L112U0dw04?=
 =?us-ascii?Q?0Nbc0qzkEFK8RiabNdkA2zFYwlc66ZncY+iRMC/tR9eCJFixFPLnYoCReJ8D?=
X-MS-Exchange-AntiSpam-MessageData-1: ufD1f5TFcZTFH2rbPjchlTGUqm6zRvik/7I=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ad10e82-0898-4900-6efd-08df5cf6da0e
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:40.1178
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XUGycs0gSFQxeb6wPP8snJtmQh2RIwDlVEbQ5HU6tvEUyVTIJnLQXAPeG5we6bm6ohI6QoZYNp7gk/o8THD8X+HWjvx8FQRic3/QMS6vBls=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9351
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:05:51 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25440
Content-Type: text/plain; charset="utf-8"

By only patching the control file on buster, all more recent distro
versions profit from the debhelper 13 support. Further, this makes our
build patch-free for all except buster, making it much easier to apply
custom patches (or more recent debian branches) for testing.

Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
---
 recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-=
bsp/efibootguard/efibootguard_0.22-1+cip.bb
index 601e12e2..8c8203f5 100644
--- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
+++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
@@ -21,8 +21,8 @@ EBG_VERSION =3D "${@d.getVar('PV').split('-')[0]}"
 SRC_URI =3D " \
     https://github.com/siemens/efibootguard/archive/refs/tags/v${EBG_VERSI=
ON}.tar.gz;downloadfilename=3Defibootguard_${EBG_VERSION}.orig.tar.gz;unpac=
k=3D0;name=3Dtarball \
     git://salsa.debian.org/debian/efibootguard.git;protocol=3Dhttps;branch=
=3Dmaster;name=3Ddebian \
-    file://debian-patches/0001-d-control-Make-compatible-with-debian-buste=
r.patch \
     "
+SRC_URI:append:buster =3D " file://debian-patches/0001-d-control-Make-comp=
atible-with-debian-buster.patch"
 SRC_URI[tarball.sha256sum] =3D "6c68c541311dcc8c2be0042f7887acc2a24d2ac68a=
88d426380fdbda9f476ae8"
 SRCREV_debian =3D "5d27085b1fcacce130deecc5347792437acbeda6"
=20
--=20
2.55.0

