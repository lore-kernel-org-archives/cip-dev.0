Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=sQpGhXjZ;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uhGEqUZRxbOKKRokNpYC5Jp6nEr8CiuSZBpFJH4tLPO6swDPm9iP95E+h8kepiyCdnWRYPnx3MIARWh8VO+ACwfTgUKJmSjGvLOyfuAVt8E9fvrXMVicZO6nNaDdIwA76KuQ3XymjPblfa3xVyrm2eHn+Cn+sgkHKP+G1CmOq2q2C5gmfBIoJL5A9SbaE4CLiKNh+aRSVN+bC5YRHqNokfw1V/f0VkgTOo/uniYlmbxysHyZNeGYwKEjzeoHvqzbBjI8FELLb5FIN6hLoGCnp6VWqm15VpWRyVLcdVnms0P8e6VQ1yTGgKjnfycO3SBuwMZdmNYQZeBiVY56sXNWGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LTv6KTbGhixXrzG8PsNavbudCDoTdS9F5DgwYxgEkUQ=;
 b=MjUt7ZKM13Iyn2nSR8wqFQjdPa6R0GkF++RusBejrghIilxG4nbjj+unk2VDoCEuk6VBlffBmR/xWIpLX8CoHwkvcb4l2c98SDNL7lYMvQVraCb1xydBMAFq+4cDN9uAze5SAjYalprcB7tQWzPnmfkTbFsBlkbuySyTjGvyS2vtwAYdicW3NB62WYguPGLfMqbzrTylyLShahw71Dr+3r1wG9YzMvio0KG/TshP7+Nx5vV/9pPLpBNHtKrMuSUcYwgaLnws/AzTHV5d+XX6R68+WeRDzX7FCUS/nm/5TsSgbQBnqvPfgToDpQsUJFOLrUdLKZIBjuGkV/HGpw6Tmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LTv6KTbGhixXrzG8PsNavbudCDoTdS9F5DgwYxgEkUQ=;
 b=sQpGhXjZ36UFDKd9VNgbpIOuIvurLSu5xZ/REdU/+YI2/6NNChz5OkhPVv6i0AQyKaNS2XR6X63y0EZw6rBqGYJ/XVmxIXhj9S6r+lm3+TzgyXC4J9IO2f5DHwJ5q4BXPEsOFYmMOnlqBA7Akw3yQuHOhSjjdsVXcDPGOYXTcSIV32NaAMdl3+GwvWtx7Oqs4n0eExW1jntFAC8/R3031M674uuwRibVmmFaC2htiocV6twm0Q+IbLV9RHdLey2dMsusceg7Y8o62k1ogV4cG7xbmVpsp/I6uA2cHVUrnHZanBXKnnIyACNIM7Q4JSk+hfEjZF8vf9bgYOtb+TTAJg==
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
Subject: [cip-dev][isar-cip-core][PATCH v2 05/10] scripts/Dockerfile.lavacli: add Jinja2 and YAML, pin to trixie
Date: Tue,  1 Dec 2026 15:15:47 +0100
Message-ID: <20261201141553.379881-6-quirin.gylstorff@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: dcd9318c-f04f-4b51-66d9-08df4fb5a153
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|22082099003|18002099003|55112099003|10067099003|56012099006|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261022113327099003|261026121527099003|261022115727099003|261026130827099003|261026135527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Erh7BCKvju304DSXPYQ+bPf2Ojx6MoaCOv+ecWfNlkHDg9LCCVJDXenT0CEl5S9ToH1BWrCh8Ty+8YXVigJYPxMJa27Id3iwivxtFcP0LBn2m1TaS8Z+u1C6/zeH9P7FQIJYxNuysJJwChuXb+8h4a4L1cKuCEsC+F1LuBMpOFQFqZJgtgEGtIl+88wch4PMsKjiA/j3qo75dup1UHHVbeH7HQutlOCeW9InuVQJDFsLifecwm45U5sQG7IlEggAR+5i/b7Bcsqh8KTDtXrVmsWMmtJSaa75+Cp6hbBChgB8YuU2r3onJf9cS3OKERYBFsrThZk/FvgdYEl3KdoiHzMIDXS0TyEzXonhvmzrM5ExSJOYg9GAHHWBL3ZD/ua8evTaZooA2reR23WgVCTca/Jko8eZF1aSPVXhIPvtr4B9xXqLPy4FBr14Qj49JNp5oRbzly+YceyBAwHZYl8GKK3XIdytstObAs3njHKXOto1EuGIY0QA+8wEgktCqtKi93STYvT6g5yT6NQ8to36mnhdExBbbwCWLP8m57njOtrMUPjTHTO+gQfKTMJsGez3kmzxIvxNbJ5M4YfoSFoQNGtn6eoRS5A65J5iJmCgEhOb/Uc642CB5UMFHImwg+eOBpPcNnN9EJIHMa7FVXV8W8sM+Oba8aQ69pNN8lhgyG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261022115727099003)(261026130827099003)(261026135527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?k7mXpkefi9/W7yunFV31j77cp2Hm4ktTJ2v1G50TfkW09K0wzMn5U1lx7XSH?=
 =?us-ascii?Q?ud0wAtm5mqvkfUc4KHR7wD9vHDryi1cDdDPZV65P7/Qdg3XF/B1mEfOomp7r?=
 =?us-ascii?Q?3mMu412PT7AMafH0SMsk9Z6PlsbW6ShUE7GYVdXl5MWjKoC3DK/srYm7Zddz?=
 =?us-ascii?Q?cL7vwObNjrTeP+nC2yDyKVwrH7i2VXQvKGn//pZz3KhJkWesPY6Iql2lPgcB?=
 =?us-ascii?Q?iMA6WIw1/p7myJNg3fH8qj601OHQl4AzJJi+redE0URGuDY8iL8E22K4Z9z9?=
 =?us-ascii?Q?72uMNkjHQvJ4OnB0qQXssp+km3L2VZOyLadKOwj6CUktGf+jDTXctVI0JkBk?=
 =?us-ascii?Q?vyYnSFA1N4GmC9kOFn5pnha/6sVMkGg72AU7Y9nA8NkjEs1uQ7+BloQ2KGdf?=
 =?us-ascii?Q?aCM8rzGHRW3E9Lhxmb90YequBTEXE+ol1WObKLRdkJZ5AFiV+FwVLyBRXBUH?=
 =?us-ascii?Q?uzeNvI7PHZOqhRCDvJogATD37N5RFzoWRRzypIFY7BGS2f40HWrhu0+d7gdQ?=
 =?us-ascii?Q?m9pEsd/pZr/jE4jSSdkG4xesYhTz1f+uPon47nxJAVMtxMHyR/1PfNssa2XD?=
 =?us-ascii?Q?5ILOze3J6ba3f4Pju81hOpHbflSoVYOwkg4LDAi1XLG/5CXqfMjm4w3PtneN?=
 =?us-ascii?Q?pTKx1Zd3N6QNU7aj/C8cjqQ2ts5rsgh5OJEzz3GJ/N1PKykneWt5/ww51Flu?=
 =?us-ascii?Q?6QKiPID4LZzYSiOMgm60OKeAa14Xk8eFvtYzgqA/JqmLheR9GxMRXKP3RIeA?=
 =?us-ascii?Q?uDbM9vEOdJDqdLTs1r1Ff7UXMCcyjf41yVKM5u2wAuPjIBU/4opJqiE81ClT?=
 =?us-ascii?Q?ySUXqLD7pBgHEWLyNG8Yl8tCJqoTjpVBFRHgy27ZL+dhpftlPdbkoq9mc8DR?=
 =?us-ascii?Q?TF6ItpUUhJEYKC4Tc+OLULAiH0sUXT8BXuzO/H5+EvRkjiktldMBmp+yRyLH?=
 =?us-ascii?Q?F6KyZfu3jMx4rTUx5BRuW3rI4Tt2xUo4VG2eebhOFg2vdMT6wr+2yDOqQ8ri?=
 =?us-ascii?Q?nn5UGzixPijzFJwnGvEcS45kNmT2g9jKby2sIztHVFlswjjWY1blYjnKzuTw?=
 =?us-ascii?Q?+legjKozsoTIL4HzZvW1pxhSLeImLPs05T/8VYT86Z0ZbVjJ6xjAqEVLZdHI?=
 =?us-ascii?Q?zk1mPMlThEyCv5TCmobwdzr/ThIedMTPGEMio1BKJ/gPSG4szOSdYPu0+kMy?=
 =?us-ascii?Q?aGue5ghxd/RmMaGSWdc3kODhblxi5gokk3K/oarTu6p/YFCWGyQXBlwXy1ov?=
 =?us-ascii?Q?YTz1XC6LAc9jutEbhJOuSfqMl/N7ddyOnXu7GgrKydSLPQiF4xtHWbiDB7en?=
 =?us-ascii?Q?ii1xpX1xkJGaxJUJR4Lo4QIUJ2Hxj4b74NF1Ah5E6RFQb05OYT/KbIujyycy?=
 =?us-ascii?Q?qFjS5KFgnRh24/4sd4HENMJ4xJ49w9TIak6biL6G9Zizs6yjB2d/cfw8uHWX?=
 =?us-ascii?Q?GkTwNwKqByeQdea0hWiKx0w2BaGze71iKGeHwLKbMdBiM9J5TgjGSyVyvtU4?=
 =?us-ascii?Q?nrw/Vav6LrXLHUke/2E8JFzhkDZGD66hRvDLc1vxsLI9FvayFj0yFL7KZ52G?=
 =?us-ascii?Q?0AVjRO3irTNMxIquAeXdLExxFltA2ykLlgCe9FK3CNVQPLbKp3WatbqeSBzv?=
 =?us-ascii?Q?hjvwsSFZiPoj+iyOkfLIhNvad0OPE3YcCcJv9dGLgraLB4spgWouEAxQfBxB?=
 =?us-ascii?Q?Yv+B/HTVz9WYfsU38vPfmYVCAsqz0BR75w4Styu0GXceOOBm7bThgJn14HIR?=
 =?us-ascii?Q?fDEKXWn8OdPhdhk19GYGllPM2+ZS63U=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcd9318c-f04f-4b51-66d9-08df4fb5a153
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:02.5957
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V8Qvb4sSiEcqbku6+A6tAEBkhC5pv+W5+Qg5h2xnE5pijnQTd4k50T11cON0CLfqCuaSmKzC9JMfpuJbQ2Lu38oO9Pk8NNiaOg//OsrFb8g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25260
Content-Type: text/plain; charset="utf-8"

The LAVA job generator added by the next commits needs python3-yaml and
python3-jinja2 in the lavacli image.

Base the image on debian:trixie instead of the moving debian:stable, so
that it has the same Python modules as the CI job that runs the unit
tests of the generator.

Rebuild and push the image (see lavacli-container) before submit_lava.sh
uses the generator.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/Dockerfile.lavacli | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
index 763ed4dd..b1c89ca9 100644
--- a/scripts/Dockerfile.lavacli
+++ b/scripts/Dockerfile.lavacli
@@ -9,9 +9,9 @@
 # SPDX-License-Identifier: MIT
 #
=20
-FROM debian:stable
+FROM debian:trixie
=20
 ARG DEBIAN_FRONTEND=3Dnoninteractive
=20
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends gettext-base curl xmlstarle=
t lavacli
+    apt-get install -y --no-install-recommends gettext-base python3-yaml p=
ython3-jinja2 curl xmlstarlet lavacli
--=20
2.56.0

