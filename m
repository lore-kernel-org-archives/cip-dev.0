Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.163.1797958695107292218
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=AdPP9phb;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.49, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BHuuipC7tSxqalUAfCCIrfi/U0J9Kw9XlbOjfO9PxpIvQJ87W6NQXvA2b5gIasYasM41akf455txuqPwgz1Sn0u/cXUFLrL6B1emjZ1O38JhVYrJueYNRoxq2GRhsJZhfAIZZbMBABA+E6cB6GnV0744yZwraM1Dm6zK6fmqBHkEbzxBtwbeJ84u7V6HjmiEjX5UoJOXx5XK868DyT9xZSwsrNSLhgTfDdjxf1y68/8xEoAImFTwO9CQmj+0SUN2xC/o8inUDcgcTjGnBd46yKTUser1QOwba8PE9Wieb7HAg3Rau5pE6DIHPs7HcCHbQUxvHPbJUo4RWMa4hVTeqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KF69AdZGii591Howdj052pAGHKSwEe4p+hcRkGPS71Y=;
 b=Qd+GjfQ6NW7Bw2HYlS5P9LTwCbWgIwQztuT3tU6HDH4Kj6KO4Y8HclZzK7dCzBxvYMz65J2F/n3Z+OXg7mPErYmbu++iKbL6QA5QWi1ZxDR/gs9+RBdeNrxqJ3T62Scaqq7GX102d6ZEIj10IsSsORzoDl8BtlX4afZdGh/yIrzEHUYNGGgGib0UIEABKMPbKQgwpb1/hgCI0JIDzlSyCjnnpPY/hy6FiOQJxLJxBtT5FhkLED2z2PpYJfIZ5SbGsPV0Hdq0Qx14cgv+6yvBTqybWIuGFWLmmB+nWfK44Zhyne88y0Gj042R6DJIKwnQl9ADjEuW0NwsVfiYk7jUUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KF69AdZGii591Howdj052pAGHKSwEe4p+hcRkGPS71Y=;
 b=AdPP9phbKHXXX/iNjzO31YDZhSNr5x6SYAindGGBiL+pwe0wtzYL9xoGXKxHXGM89D94SUYD57w//C94/EVyzXJAJktFSLgaEDK4dRbxD1jw2QvfUGnEscngcO7IAO7qR1u5wwlH48ohPlD4foSsYOnOp+uiHtmGAaF4FPZTHEM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:12 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:12 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 05/10] media: rzg2l-cru: Align bytesperline to hardware DMA stride requirement
Date: Tue, 22 Dec 2026 17:57:25 +0100
Message-ID: <20261222165730.2453319-6-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: ZR0P278CA0006.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:16::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB12619:EE_
X-MS-Office365-Filtering-Correlation-Id: be66518c-dcae-444a-4948-08df604cc39b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Jd93PGmcBHeXLQyzDvEvfZ5EqBxO1pljZGDdyyH0AuGiy2ZDUfOoJxGAnbxQNsYNzkgPZ9105DCJma68A5VfedDexNVKQFfLypaN7FXKQWFgFHp0tCZ3JVrQHEscbgmy+zTVpxeEKZhU0t/dw9Ic3YiUtv76luRoxDKWpJozxzW4FCsu8hAzNL/XFEiVwzIkLDagK0fjoSzeWL32CF7daamT5n+djKFfLDLx8tdgOZZEfEkSpkvJiphTcGNg6wZZqlt7r3WiPIgdjWOKNY83sJ2pL/5LTgdL0o524wLtLDAG9Ht+glEWBGJNbZ6o2jzSgJMFC0NHrihRBtXRqfit2TGwsPklHeymusOz5FB3rM9qyG0egqXA3LL3PoVMQQ0/N0sI/vLPB0AzYVB6TSfazVoHxRQ5GzA4Xs0Y+lcKU9L6X8LrTIQPmnEV2HS5kL6RB0U1F9SwLoHtaxsCZMTWy9eJPjxRXhskhUt3YURGcGiJZetwvivK4G90mgOmM3QI+ozDktJ9yw+MqwHQ1WNdSa/IwO3u67a58MptiPmE06iwdYZuc9el10iQ8tyxxIFMHJOeeiNM8M7AYxfaIWPTbXTC6uMJdzo5WGxfuJuPcXVPrwOlBu0ZaL4ZAFOXcXnURqBhxbBNlNeBdQsJzhYyCaDdGzZqgCmmrqdUnxbmbvg3+YWkjGcmMJrHP3TJqOYWd0HWTrU0V+GEzJYEdDFb8I/UPVnhDm7A2HvoLulxg/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7iDhWWRlkA8IsiBCIHh9xW7nlT7YuLdrLjG5R/d/3Ws3utb2ympgW4m6X1Vm?=
 =?us-ascii?Q?2qaA/cRBLacq9CVnkZGnMeOefsHriEuuxwZiiysCyIW+wbnC+DCoJ94z8iGR?=
 =?us-ascii?Q?fyXIrDIFlyKVW/qVXJphdNQb9O/yetVfzZ5aRm35NRH2PXGBpHAwL0pUE2GG?=
 =?us-ascii?Q?z07lSIUOZy02dIs6uXKSYNj9W7Ml553MlZC0ztOhKYJxO8sIVt7WYPdBKZHO?=
 =?us-ascii?Q?7WIJZXw1h9hbIexlqjvycyxPdBK6XHIw7NBEO6RZvYlz0onm3hw4XtLhBr2R?=
 =?us-ascii?Q?FKLmrZe8LpXSAc87gCG+V5VY62qx63CGbDZPMxmedM7WRePmKsH6LQzNTx/g?=
 =?us-ascii?Q?FhUA8KcXZyWV8r//lV8NbB8Q6FLwSQjSQsz+Yyg7nAEQnSEND8NP/juGUiSB?=
 =?us-ascii?Q?GA/zWR+9DGiYiPW1sEvit1m7lsJf2eQi5AhdA92nT7uWK8mG/HYCtMbvT/vF?=
 =?us-ascii?Q?kE6YgbmZN8U+nCeFJeoO6GIDw+Uv1/qCQYVfRQ2H3Hz1CRdE1JEvAXvdWsfU?=
 =?us-ascii?Q?QZXkVeZ6IY72uD3MQDEka8UTAnDBTre40hkoV5zkmvbW8K2CkFIkKVi79XHo?=
 =?us-ascii?Q?VjF61GRgOCXMKTAyUs8td/hD0rg7EZ7IjCiIjNr/Hfyb4I2/nFbAzjnffurm?=
 =?us-ascii?Q?MCOYtfVMm6DwNqKbxm0d9w9ifibu7C10sqXMIXguHVwoOrouBPNEHM3fnZU+?=
 =?us-ascii?Q?mpVh/kyDhEEQURYGw5Zne1CAAqfXSh3HfIAPIcFElGpCrTevtIzOYomMyTR7?=
 =?us-ascii?Q?3QuyjQ9zuVXDrGiICG3znvGjujy4o8yMe3QKJhhhHloxJIH7x64u+DSx0x19?=
 =?us-ascii?Q?KeOPdsaZ17BjfRUALQAwvChE+FF3Y7G9++7JGfHHXAl3kicsll1FKS8+Ai62?=
 =?us-ascii?Q?mgNJ92uYu//n4LOyDlkWalsBkQ87EEoPWuPmilQyGbhgjqzTouddDRxoU4o3?=
 =?us-ascii?Q?qaDCmjPSkwPL/pckC9VVhJ9VvjJB9zPBea/K9P90Z3h9D9mv8YNbnZ4u0uHv?=
 =?us-ascii?Q?MhkJ8DWMR6JC9t83yegFiUCpHdIyvLmZhJ6eLX7yYp/pX2I5yCJlfGDlGtxu?=
 =?us-ascii?Q?XPMwABJTSD/Wz+5LcC1VE2zgEEVBhzjWclx83HlAG0fJz4mXJD6Mi02rMpby?=
 =?us-ascii?Q?14sbuntj9HKceQ+6XvH0bUcRHdW135UEY2HR+WQVIe0AGzXj3mwbrkCCj8I7?=
 =?us-ascii?Q?PO8wGlqgPa+3D5T3bY/k6v3m5facS0s5ACak3D3qHUf8oj79X9anRIbA6eCU?=
 =?us-ascii?Q?eKW66wUi4ZHhVbKRcWVVH3qGTQ7GfosMrA4OEpoPz53HjfvPUnxHth2JjIFj?=
 =?us-ascii?Q?y9/Y1zNTr7teoU8EINtliDqDNv9rW/f2rlsb2FGuo/Fd2kWMYwe1J0T6SxID?=
 =?us-ascii?Q?RARD2RO4UfzIqTsSzXld3Ht7YAKu7aupDvT8Od3Kh6RdQ+EwEv+Lt+0a7xY9?=
 =?us-ascii?Q?9X4qG5Ppf7AL6mUSUISobEPr/cQd7WaVRyDWWs+py9R7zLED6ruDmH1hSZSk?=
 =?us-ascii?Q?6H79PJM8EsywIPWoYv2dFSLsuCcQIiA7LcoFDNSpsri3yDRzmPAx3wqMBJTm?=
 =?us-ascii?Q?w289tywh8JjPWFWZbz3KnBLeJnJvra9vEFhiU4LptkLxXuQcDqlrqAU6ZI5P?=
 =?us-ascii?Q?WtYL8s5vn15WrCfJ95u5fW8IccWgOQT6aaxQl7FgsiwmS13ajIlJp8G3y9vE?=
 =?us-ascii?Q?rGoh7rGwgyLLlOzu8lKXKb/9PIxUiOQwyrcC4Gzmcbw55kbthzgTZz4ZFFDD?=
 =?us-ascii?Q?2hSjaBR569pb6nenPQeIEWoU48VUJwaw5Mb9looiiWdy/wdhmI++?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be66518c-dcae-444a-4948-08df604cc39b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:12.8249
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ioeJ1qWMV7c9IBhaApltw3fws8uwFzfYSJ0edW0VP4kF2tczDgzaQ9MraR5YInevpa2o/wHzV0XESWSUHRwXFecR4AyoouBuBZDWlT5mrPcYU4vRnshNVOiRG/HrHoCq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25467
Content-Type: text/plain; charset="utf-8"

commit 56c29fa3ee666197516a231e75aed789ae9c530d upstream.

The RZ/G3E CRU programs the line stride via the AMnIS register, whose
IS field encodes the value in units of 128 bytes. If bytesperline is
not a multiple of 128, the division truncates and the hardware uses a
wrong stride, causing horizontal banding.

Commit ace92ccef0c9 ("media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()")
replaced the open-coded aligned calculation with v4l2_fill_pixfmt(),
which sets no alignment, reintroducing the issue.

Round bytesperline up to RZG2L_CRU_STRIDE_ALIGN and recompute
sizeimage when info->has_stride is set. RZ/G2L has no AMnIS register
and keeps the values from v4l2_fill_pixfmt() unchanged.

Fixes: ace92ccef0c9 ("media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()")
Cc: stable@vger.kernel.org
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 058f90782f48..10a5e0f77ac0 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -943,6 +943,11 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_de=
v *cru,
=20
 	v4l2_fill_pixfmt(pix, pix->pixelformat, pix->width, pix->height);
=20
+	if (info->has_stride) {
+		pix->bytesperline =3D ALIGN(pix->bytesperline, RZG2L_CRU_STRIDE_ALIGN);
+		pix->sizeimage =3D pix->bytesperline * pix->height;
+	}
+
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
 }
--=20
2.54.0

