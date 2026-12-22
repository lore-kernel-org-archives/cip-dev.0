Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.225.1797958801081393942
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 09:00:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=mMgtV3la;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.45, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aykwNzeQfpU4Y1t6N8/mlhJIwxjQeGTKBkiNqj66Rjx3VTADCQl8XFFXG0P9HuYRiz4+x2dCExummPY6jz6cKXoX6ajM6MwUnfd8EUZVsMuISz2S9JHJu5ZqKn2k8bppA1OQ2Z/MXkJjJCd6+SE5ttQ4ZlgDbIIQtQBq+yOpd0FW5rsswP5LxUh4PmIws7ITw9zJbk7X1YHTEY6qRNCDCbyzB9AHUtND2Yj/Z0FzU52dtG70oLhZo1lEsoriH3hdHdtTh3hfQJtaj+Z2PG+o3/0ms9qdMKkHdI39okIZp1dgVVY4sTZssY9jaoe91EtrDvF40mSd2OgcLnIekylywg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWUbF9gQInbqAscm1EVHNBcCvN/n14lsDGIUfyOXXjA=;
 b=pAlShwGO8pvnHzEena81sWEEI2MSDpaQvVd3gKp7CnpE1nM6BvPM5tJ28HMFGdw9NTQJjupcwyaIDaj+aR2qHs64a6u4ZXa4dTT+YbTZCdxopsAJ8pAzM/R4lh2CyTiTK0qA01QeHayRV7Lqrwvg4DT0wH913hteqk0JXwzYb9Hio0i5EGHjwLxbH6wcZwmlepeoCoIh7GrlHoelaycs88SeBHcFCYtgPoyU0ZFaybn2MVaOEZskkOTsUH+34ySdUlF8wLzcoXr1vnHw9kCR9HjU8saqCjzj8sPsHwJxkQG894C9HELqPQ4lL2RpTEBpQv7LUn4TtWs78YEpAk2n4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cWUbF9gQInbqAscm1EVHNBcCvN/n14lsDGIUfyOXXjA=;
 b=mMgtV3ladMYUSzYaG6seO13G3GfTK4a0XEetJE5gkDS7ABZI7YTwq9UYFaUd7YvUaQwS9m+pUv3JFf6BT6PqIQmBaROl1zBq9hlMRHEX2ORXMS4Gh26L3oaMSY3SAXRJZa5sTbOoGEHnakt+Gfa/pPL+k4YNboth2DIPYq9C/QM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:59 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:59 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 8/8] media: rzg2l-cru: Replace has_stride with stride_align field
Date: Tue, 22 Dec 2026 17:59:05 +0100
Message-ID: <20261222165905.2453505-9-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0439.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::12) To TY7PR01MB045388.jpnprd01.prod.outlook.com
 (2603:1096:403:405::18)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSAPR01MB7398:EE_
X-MS-Office365-Filtering-Correlation-Id: d7d9f0b7-7b54-40a7-0b2f-08df604d02dd
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: jVtTdt+YP/f22Q87q/5f+eDz8Vy4HRqnAsV1dIULQX7xO712ADCzWeGOteWpJFOp7OKnO/BHGSFHIttsQ+UcW5B35QDwrpA7EmtOGMfGFfF2A4YE6twUxdaO26LzU+fCxt5ZT7OzaFmOoMfZEBmK2TLPneIN7b8bRd13do3fY23xwj7S670DyGwEqeVTbFGQNAqPNFF+vkEo6FHhP/SzpDbeBdupnt8s6Xs2nfztEmywKjkH9gllm/T/HYeCzmzkepkDsCv0nPvAHJpYETPJ91IKK0f7i9/hX9gCyaxEpPZNCh+0/Eowo1hU1G0J/iq4bGOOd1I/dl5XnmXxed30KVXoXB5rBqTDi9k8N0xhpvJlakBcoTVs+hJDHa89rYLAFmlSlH6Xbzc5Ng+MgcsXvoJEz7PT8CE3sfr3oPFN2JDC5kMOULa2DAcnkViyI0Z0bKItVe/2G0FGSo2HgoRqdMq1QRsfCB5Z+2Tg0M8aOF5iH89GgYF/hSPyB6GYTYZKruKpZ8jp7UTeoCAu/DumLymy84zo5JR2AFKCD6dSgLa1UrxFiwlVhpIMkJTBmD0plKUzoFutuFlWsAi71HVMvcHDk6bcPF5eguaQOwMRLJT2J6tDNFPF57tCoLTL84S5Pfzne74cpQgkl27uK3IBqdwbXr/cSWkl2luRQMe80zhXKgNGvaP/9qw5KBGa7/26l6EWeYhEFPzDmLjovRCZiu/hn7OUqNHmO6XG1g58DeI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V+wEAy8zNvZGcPlF1B3qNoSlnHxZ0hTB8HA1Tmck5pN0N3pY5LZ3EwNihq1/?=
 =?us-ascii?Q?5slVHvFIF9qZNNz3lONmG5sMGrh46d97KjBTcmxrXXRH47/u5LqOh7GQ8mw6?=
 =?us-ascii?Q?RiEY/9vQDKUDO+2UOlwRSdjNKx9TCVGxBqwb9aCxNu5CgE9Vhlg7Y2c6ypN1?=
 =?us-ascii?Q?jTRqVz7eQkR5eFF6f0rwShUVGOttLts1LpIdbCRk0BdXSPloF0MW5QOa7i0M?=
 =?us-ascii?Q?gOnvC+gTdgdNrm9bzUdY4UEX4v0BLx5fZYYknmOSSGEz4jVuWsRIZowtFheA?=
 =?us-ascii?Q?MPsrtq7OIrEYRXoQH8kliDPCP1odpjseaORqD866jRMQTm7YaMzUc0Z540eB?=
 =?us-ascii?Q?9QO4vhPY3lRM2wrQ31aymfX/MDSd89cRUFTEyNLvZpyP/mX2Y5oSKtyFUS2O?=
 =?us-ascii?Q?TVu6LnRyh55bHm4US6NisMiSPgw5X+ATIA5N3HlDSfBIt/Ocqdl3UfG3PpVW?=
 =?us-ascii?Q?ogrNVxCDPJVKG14XiPOYv10WhqvpTAUWFfzi//S4wM7G+lXdi58CRrlBIfSw?=
 =?us-ascii?Q?HaPSY3arzAPqq4UB48WceVL8OU67t45LSMfHrpfDeqApMi1/jTk/EtvuaGXq?=
 =?us-ascii?Q?Z6cFdk9q8hRHUv+2GfwMbJGQq54AoVrcciPcG2L/HabhxW+ckTupiEPeCuDa?=
 =?us-ascii?Q?I6RdmcM/HpTdML+A98moIrsC8EXvrg/mva/iryAfWBxWGFMxQTILANbP31vO?=
 =?us-ascii?Q?UAZHpbMKbZpbfrK9xy6SM6XfhU124jnQ4zI5SoZ9lvTy+ON63xkGXuaOxCkT?=
 =?us-ascii?Q?9lgMOm4R5KTByUG2RpTpoF0i2KKWhMKQ9DHlTwabq8hKfCnED0SWjB2tVx3w?=
 =?us-ascii?Q?Hxb7Ru90yJHXvc97DDXqI03VCSHoYitAxQAdRjUGtwSrgt4h4//m42J9vH5C?=
 =?us-ascii?Q?Uwsc7UlVFUnWvV+RLXsgYW5SxN08eFAvMyVzYscFttvGCdMmhDskSS+oEWJz?=
 =?us-ascii?Q?bk5NO7N/VMQXoVopj337KtP0+A6gKumcgeUbUCr+2cwPBSQdaLF8QgrDUMc1?=
 =?us-ascii?Q?UfGIuxpK42VlfwjA/HbhcTfeKx1kSgCkcmXxs4zuGK4UPlvZqAL7S2lMm/qN?=
 =?us-ascii?Q?TqfpYJKxZiBDaBvsB1su5Lo+v2yytNKfBK9yQjQSh2koYacP7nqxQcuq88n5?=
 =?us-ascii?Q?bg7XCueenJPUfRdjGS4Go2yjf5Ljp1ThlHmG4FNw73dUIuzaRjjQ/K2rhqIv?=
 =?us-ascii?Q?wxWdZR9HjiZPxCGrFp/yE9S5S9cDacFffYCsQsdUSLA5DxMnD/N7tPeV2ouv?=
 =?us-ascii?Q?DM5Cu9Rset3wV+l4CRANTei/MD0n9ucaSVZJZBSuwl/gO431wz0Dl/EZaKfo?=
 =?us-ascii?Q?YJ+nYGIgXkONIY13CIDbGVJrJ6cOG0Z77AkQlNZUElPdjvPOHkTvLfvarCFi?=
 =?us-ascii?Q?Nl0ffF9aabrlA+KypHE2/4SZDoqz/qlQp8NGZVHTRK5cF2SAjhAH6cC6B8fp?=
 =?us-ascii?Q?jM7AE12LX29b9r/ppd4tyInYK9plnPxtn4nwJNBW5GJbl2NiPdmVjDJaPEwh?=
 =?us-ascii?Q?AprcRnfnrPQwCc9Prwu0gqJJpyeoqNhUHDWzGMU/u2ZyRjBqxs8ZG7KR0Ut6?=
 =?us-ascii?Q?8qjTS0JxYwC7hXWCI1o6Ik0LCIEg0qQKj++QuifVRzfx66w87M0QBJscX2Kf?=
 =?us-ascii?Q?amUVnl36KDkb3klTzgJgqzjR4OZKdU5AG5A+8FdQUn+ySty2vseNm5QLfVh9?=
 =?us-ascii?Q?zicwfXwLUFoHRaBY1bHnu0NnUQJpqFgkhF3pWlyJnXqURGgiNNHB01QScQvp?=
 =?us-ascii?Q?O6JlhpToIodOUPyCq7eJ+dl6r9Ky4jdsOaA8LdiGP2+qNkd6inUq?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7d9f0b7-7b54-40a7-0b2f-08df604d02dd
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:59.0568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQ91i2UziDBxtPCQh0F9aMr/dOoEB2PwZSArBN2JJSVsKq/0wrHM/aNeZkKLBcBZE6OOzkl8TdSJTOco17NLNuVneX9ZhcIlbnCOWNKzBdaj7casY9bTSEGoB19xLinE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 17:00:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25481
Content-Type: text/plain; charset="utf-8"

commit 3542921bd11eb4e8f3efc68991bcbeff337cb8c7 upstream.

RZG2L_CRU_STRIDE_ALIGN hardcodes an alignment only RZ/G3E and RZ/V2H
need, as only they have an AMnIS register.

Store the alignment into rzg2l_cru_info instead: 128 on RZ/G3E, 1 on
RZ/G2L, and update the code accordingly.

No functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c  | 3 ++-
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h   | 2 +-
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 7 +++----
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c b/driver=
s/media/platform/renesas/rzg2l-cru/rzg2l-core.c
index 0beac6f75673..60d987648c16 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c
@@ -431,7 +431,7 @@ static const struct rzg2l_cru_info rzg3e_cru_info =3D {
 	.max_width =3D 4095,
 	.max_height =3D 4095,
 	.image_conv =3D ICnIPMC_C0,
-	.has_stride =3D true,
+	.stride_align =3D 128,
 	.regs =3D rzg3e_cru_regs,
 	.irq_handler =3D rzg3e_cru_irq,
 	.enable_interrupts =3D rzg3e_cru_enable_interrupts,
@@ -476,6 +476,7 @@ static const struct rzg2l_cru_info rzg2l_cru_info =3D {
 	.max_width =3D 2800,
 	.max_height =3D 4095,
 	.image_conv =3D ICnMC,
+	.stride_align =3D 1,
 	.regs =3D rzg2l_cru_regs,
 	.irq_handler =3D rzg2l_cru_irq,
 	.enable_interrupts =3D rzg2l_cru_enable_interrupts,
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h b/drivers=
/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
index 4c37ce72b4c3..e6ab561999ce 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
@@ -92,7 +92,7 @@ struct rzg2l_cru_info {
 	unsigned int max_height;
 	u16 image_conv;
 	const u16 *regs;
-	bool has_stride;
+	u8 stride_align;
 	irqreturn_t (*irq_handler)(int irq, void *data);
 	void (*enable_interrupts)(struct rzg2l_cru_dev *cru);
 	void (*disable_interrupts)(struct rzg2l_cru_dev *cru);
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 5cf2fb5d9fa7..dd35c6b56b4b 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -32,7 +32,6 @@
 #define RZG2L_CRU_DEFAULT_COLORSPACE	V4L2_COLORSPACE_SRGB
=20
 #define RZG2L_CRU_STRIDE_MAX		32640
-#define RZG2L_CRU_STRIDE_ALIGN		128
=20
 struct rzg2l_cru_buffer {
 	struct vb2_v4l2_buffer vb;
@@ -264,11 +263,11 @@ static void rzg2l_cru_initialize_axi(struct rzg2l_cru=
_dev *cru)
 	for (slot =3D 0; slot < cru->num_buf; slot++)
 		rzg2l_cru_fill_hw_slot(cru, slot);
=20
-	if (info->has_stride) {
+	if (info->stride_align > 1) {
 		u32 stride =3D cru->format.bytesperline;
 		u32 amnis;
=20
-		stride /=3D RZG2L_CRU_STRIDE_ALIGN;
+		stride /=3D info->stride_align;
 		amnis =3D rzg2l_cru_read(cru, AMnIS) & ~AMnIS_IS_MASK;
 		rzg2l_cru_write(cru, AMnIS, amnis | AMnIS_IS(stride));
 	}
@@ -958,7 +957,7 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_dev=
 *cru,
 			      &pix->height, 240, info->max_height, 2, 0);
=20
 	v4l2_fill_pixfmt_aligned(pix, pix->pixelformat, pix->width, pix->height,
-				 info->has_stride ? RZG2L_CRU_STRIDE_ALIGN : 1);
+				 info->stride_align);
=20
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
--=20
2.54.0

