Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.159.1797958686056073246
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=DVY8LrQv;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.48, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FKlAJGXuO60KnpRs5K4aeWMHgtS2tyoNiaISgRJo+Al+wXU0yfIdL+tCRZhXrBKH6ge3g2BR2jQsu30UwQeqD6hHKblMNq0uf0actrPP03UdcHMyUgPaCQ35ZyP/qRFXk/k8HlvJck06AQl1n8sc0gi26tf4v1BT/yfGv+bcC60cg1AovV0NNdZ/++EXcUxM7VrCm+l4NNw5Oih/BgkUPQlHKEOjJExjbC6bILZEdpgVsJOLZnZNK8xi37RRW2/VhbIn+SxN6c9i5yK964v31mLZHyHDTfE+KtVwFkZnrY2XZUZWrNFrOF2fuTqIoylIIOjbTcJWw/p9JgoEi0WX6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=97Ttw3UROs9nzwKZdWCfXIoSRtCfXqlb6v37QVsz0KI=;
 b=b9IljUbY9GolxXFauvNFdoEslba5u7V4vbl6bLL4gtrU9qnnJ/aY1rNmyhuP4GeEV2qee3l/9gLG+fEVRVXyuT6Zkxs0gUBCpWZpeT9Ycksf3XFLajTS+S9eZjF7r8sPkx1q4u+BjfDWmdn9/3H2KJY8irBlq45EiDC2Iqs3cEix8ddLwpIB8zDVYyTnuuw40cO3k3wAo5jVq8gdZGzc1ocTW9oPgU08kX2Gl2HtKif8OsjmQtNzorvOpavBHwKV2ezkfF800k9TUjtW9wN7HEjBDYW89W6V9djzzX0gQgnyTB1gsODaV3CniaVprtIeE7EkwdKivRxr9kBLZVrTqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=97Ttw3UROs9nzwKZdWCfXIoSRtCfXqlb6v37QVsz0KI=;
 b=DVY8LrQvNzhbqmw47sub3HBL21UHH0JGmnA0bylOZYH24Iofu8gxmyF+jAY7mwP356oFzBBrJu3JSfRV/GwPEcLiQHcG7EcTs4YOYs4wox9tzl0h6mIpWG3epZOeyKbuiIlLLOIisYa80Ukv8TeaqQMt036I1WRvtdmBvGQ1OGI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:03 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:03 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 02/10] media: v4l2-common: Add helpers to calculate bytesperline and sizeimage
Date: Tue, 22 Dec 2026 17:57:22 +0100
Message-ID: <20261222165730.2453319-3-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 64b03abb-280a-4462-f2a4-08df604cbe4c
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261102130727099003|261021123027099003|261026121527099003|261028144727099003|261021135927099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: PracgW3ywylXwVJuZrGnpTtIEOfpbD5eZE/NcRILsCXtiEmCKBDuHF1OGCYdATY7x+p3LTHGuDBJNB2Dm+F64IJK4kGEH9B9gv16Qx9VdfHQTErs4Ay7joU8xEkWWFI6f8jzlBjtqbGPcF0Ltv7qVhaAOadvt0IcYmWldj/R7Vqr425sIXsbHRnLmz9bup+qyX+2IYZUaHzIAq5mYTH+Q6jKfDwMIz0KEo9RZXDXRCtGhZUH0NP+Ip+wq7ZsBOD+n/yd/YdcoGG8fy55gfQXHmgT6X5YbYBl5iZQ5RBiZ1jqEJFCEBQFDyekHP9/CGkk8A64GcxPeF3aLUu1iw+6Yb5mgunyHO8wdNsy5p/a86LybRHEI0lIstWPdEI95pWrv7o/EdqhnQZQp+rU+N8kolgGXi384i8203kTZYazRi9TWBysNT3j898EnqdRE/JmBKilFfLy0Y+9iI2LsWrp+DDgntXfa2rN5Tf+UScDc9/EVkd30q/s+1pwxnYOiXkruL8kgmJ8zth2paY0MPOW55r/WyyZSSCbgqMAUsb/F42QMW06aIiK8AqNjVnPW9yyp0I3GG5j3pdR95jfE/mhCiPiR3Cdp6saUnEGN9Hii6JX7QS+4CNVCj/XVnoi6+b6Sg/kZkmU2LHwvCOel9tYWo+cCT4oiNlHNF2ciARCU/IS1atW9FujZnFSsQpg50y4WRkBjlOqc4LTLddb9KEMu8sJqQ+r4r7nLhKeHpxKCFI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021135927099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gUcAbHPHPwfoLqt2BaFMocaUGTrYVKwizHg6GA1xVjOeg/yt2KYKqXFqQ12Y?=
 =?us-ascii?Q?WnXL9iQBVY9qG/HzmiZMQUR3lpNmdADpVrFovakiKLzVg7m9REFaGnTnjbbv?=
 =?us-ascii?Q?vfvrrwvjJbAub85ti+7MKQ23Lpj+voUMQa0PxtCsJKEzQveHCuBqccfZE7xa?=
 =?us-ascii?Q?UbKaL9mRlCMFNZErheFvGNsz4Of9RqhHDtdU2KnxBXZu17OEifoG0L5nXsk8?=
 =?us-ascii?Q?EEl+O2mQuGCsFirZFCHcXieJS3Z0SuuVZ4HTbowZPT3h6TcTdk72DZCrhGUm?=
 =?us-ascii?Q?wPCctWcQJDxDv9IEFMLS4z6AbpdytNDavId2144UE5Qyfk7GX0QxeaZ87TXa?=
 =?us-ascii?Q?trFBzyKrjSIl6Evt+US6tCAXaH8afRyOrLptFh4E60yYM3D/v6Uj9ob9ZvyS?=
 =?us-ascii?Q?x0yv+TaAxzj1vqQUV02OyzuMIBN6Q+m1RCfOXidl6nsXT6o6svbDNxzhVIy9?=
 =?us-ascii?Q?ydc/oxCKKlaxFLUVTIjLU7Fy3S/gsq4BqC9SQBRPIroUeqxa80VETZq/eKEV?=
 =?us-ascii?Q?de5M0A4NVJRS6alGF/1Aeburwv/Nlx9I9+0BrAOkl9GVwGnmYzZJhddAcDVS?=
 =?us-ascii?Q?hVq1G2E+LUX5x63MyFavXkLbfCW4YhBRpxoJJ9qd6p4eZsJjCUlfy2DJxenC?=
 =?us-ascii?Q?h1b3IkXMebLKqArBSal1jzuU/3Okp1yBIbsgBIcnJ/EC4JRvzyfZATHtU7Jz?=
 =?us-ascii?Q?AsNJL9BZ1bPsOn3tWew++t95EegeNXLavHM6vyUSFXMOEgB+vSh97ULx7TS1?=
 =?us-ascii?Q?bxt4EpgTHFYkIf4UBaIQbyli8CQVb6n6Q/0t7sihkbd/0CcGgE1wEUU/yd9a?=
 =?us-ascii?Q?dRyXuo9dbW1mpTEyQU0l+E8iX0xlC5hPu0QQI3Rq7ZO94kH2wXOiTaap8+wj?=
 =?us-ascii?Q?DrO6FAfkkV/Dg3F3BRLyFTLPOgrzRI+XAkPdoO62WYKIl/ZFWoVAxhS69ASw?=
 =?us-ascii?Q?qMBgVTqCl34nIkqEdfmqFGDBgE1qfq+glc5cnLDczx6yW0bFd4vczsj/lnw9?=
 =?us-ascii?Q?aGj4MX5yYB2HX0XiNSZ1XGvM9GaNkKhwDaW5rKDrZFqji75h/s2JYJQVCCxZ?=
 =?us-ascii?Q?ZiV3qygfRIgLs369sBns6bSTCLtiH05DIAojY+pzXpgsnxMR2HQZeXdKqV64?=
 =?us-ascii?Q?DnZopqpbPG3rfoEu9J3lyQ8FqwfmTnRHXp//ivBEJmL1Br/Yvmo3LBtihvN8?=
 =?us-ascii?Q?oHuHmPBnmo2CLoGwxHfntIk8WZdcpDKjm9NYp+X5/3tHNyjG65uOxWvzXCnh?=
 =?us-ascii?Q?pJZNslTWjtzjOUTLz5mkCHnCwfcnIV0GWuI/1iJHQRDpCDslIfZtr2JfB8kf?=
 =?us-ascii?Q?r8I7HI0TSA3L2HzpcVxfvMyryaO8XgtjwgaQdfcBI3YI1Eo7sZ3Psbw4fgrU?=
 =?us-ascii?Q?sIBUpksVN/LpOlYligZLH7bEAT6PLo7Gfvy6IWoO7eFcTKAjNuYQWWIXMGVu?=
 =?us-ascii?Q?QyKFX72gzXGO4ZW08Ow2IBNdsVkMTPT8u6GGm9jjlTICaHeUIqwHK0DHtVlW?=
 =?us-ascii?Q?uyBxGYxjGNz/WTlFgt6NjPNmkLrgSDcUMB2BbBFIKQ/mYFVFeZ9nvoEh7rAO?=
 =?us-ascii?Q?xDF4pdqGsUtNb7mNk4mkzfq5AuixeLvEIdbA9hbMttkkHq2RbSdGxxt+rIXc?=
 =?us-ascii?Q?muJ1w8Oj1JbRlhJsPz19ZzsfdpA2fPMIjw+qzSVCSVJeqYY+PfecVJhVD1V6?=
 =?us-ascii?Q?ayj2wuSkOYE2vdG2B4u4Asc+UWwoR+C83pEM6l2VlTaqmWru+jVq8yT37YgN?=
 =?us-ascii?Q?HkF9PerFdfa/kpaXETYAuPoeb9j5DmDCLFvOkFmgauDkbd1Cq4gl?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64b03abb-280a-4462-f2a4-08df604cbe4c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:03.7353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q5yqaQ7SyB0uAgk8m/3xw3ATh/OdQ3fE8/tMq4csJfiir+pAfWyGcBb0Oy5ke/qO7KNkc3nVTb+lXMkGpLDNJBSRC7MmA94EfO+i5Myr8EZUAIJScacyvRqqqEF60JU8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:07 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25464
Content-Type: text/plain; charset="utf-8"

From: Jonas Karlman <jonas@kwiboo.se>

commit 22f572ce4e7c7fa18f46a445d4270e6d5b5429f2 upstream.

Add helper functions to calculate plane bytesperline and sizeimage,
these new helpers consider bpp div, block width and height when
calculating plane bytesperline and sizeimage.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Tested-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Tested-by: Christopher Obbard <chris.obbard@collabora.com>
Signed-off-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Hans Verkuil <hverkuil@xs4all.nl>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 78 +++++++++++++--------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index b661edcfaa1b..c42e5174bc2a 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -338,6 +338,34 @@ static inline unsigned int v4l2_format_block_height(co=
nst struct v4l2_format_inf
 	return info->block_h[plane];
 }
=20
+static inline unsigned int v4l2_format_plane_stride(const struct v4l2_form=
at_info *info, int plane,
+						    unsigned int width)
+{
+	unsigned int hdiv =3D plane ? info->hdiv : 1;
+	unsigned int aligned_width =3D
+		ALIGN(width, v4l2_format_block_width(info, plane));
+
+	return DIV_ROUND_UP(aligned_width, hdiv) *
+	       info->bpp[plane] / info->bpp_div[plane];
+}
+
+static inline unsigned int v4l2_format_plane_height(const struct v4l2_form=
at_info *info, int plane,
+						    unsigned int height)
+{
+	unsigned int vdiv =3D plane ? info->vdiv : 1;
+	unsigned int aligned_height =3D
+		ALIGN(height, v4l2_format_block_height(info, plane));
+
+	return DIV_ROUND_UP(aligned_height, vdiv);
+}
+
+static inline unsigned int v4l2_format_plane_size(const struct v4l2_format=
_info *info, int plane,
+						  unsigned int width, unsigned int height)
+{
+	return v4l2_format_plane_stride(info, plane, width) *
+	       v4l2_format_plane_height(info, plane, height);
+}
+
 void v4l2_apply_frmsize_constraints(u32 *width, u32 *height,
 				    const struct v4l2_frmsize_stepwise *frmsize)
 {
@@ -373,37 +401,19 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane=
 *pixfmt,
=20
 	if (info->mem_planes =3D=3D 1) {
 		plane =3D &pixfmt->plane_fmt[0];
-		plane->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0] / info->bpp_div[0];
+		plane->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
 		plane->sizeimage =3D 0;
=20
-		for (i =3D 0; i < info->comp_planes; i++) {
-			unsigned int hdiv =3D (i =3D=3D 0) ? 1 : info->hdiv;
-			unsigned int vdiv =3D (i =3D=3D 0) ? 1 : info->vdiv;
-			unsigned int aligned_width;
-			unsigned int aligned_height;
-
-			aligned_width =3D ALIGN(width, v4l2_format_block_width(info, i));
-			aligned_height =3D ALIGN(height, v4l2_format_block_height(info, i));
-
-			plane->sizeimage +=3D info->bpp[i] *
-				DIV_ROUND_UP(aligned_width, hdiv) *
-				DIV_ROUND_UP(aligned_height, vdiv) / info->bpp_div[i];
-		}
+		for (i =3D 0; i < info->comp_planes; i++)
+			plane->sizeimage +=3D
+				v4l2_format_plane_size(info, i, width, height);
 	} else {
 		for (i =3D 0; i < info->comp_planes; i++) {
-			unsigned int hdiv =3D (i =3D=3D 0) ? 1 : info->hdiv;
-			unsigned int vdiv =3D (i =3D=3D 0) ? 1 : info->vdiv;
-			unsigned int aligned_width;
-			unsigned int aligned_height;
-
-			aligned_width =3D ALIGN(width, v4l2_format_block_width(info, i));
-			aligned_height =3D ALIGN(height, v4l2_format_block_height(info, i));
-
 			plane =3D &pixfmt->plane_fmt[i];
 			plane->bytesperline =3D
-				info->bpp[i] * DIV_ROUND_UP(aligned_width, hdiv) / info->bpp_div[i];
-			plane->sizeimage =3D
-				plane->bytesperline * DIV_ROUND_UP(aligned_height, vdiv);
+				v4l2_format_plane_stride(info, i, width);
+			plane->sizeimage =3D plane->bytesperline *
+				v4l2_format_plane_height(info, i, height);
 		}
 	}
 	return 0;
@@ -427,22 +437,12 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
u32 pixelformat,
 	pixfmt->width =3D width;
 	pixfmt->height =3D height;
 	pixfmt->pixelformat =3D pixelformat;
-	pixfmt->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0] / info->bpp_div[0];
+	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
 	pixfmt->sizeimage =3D 0;
=20
-	for (i =3D 0; i < info->comp_planes; i++) {
-		unsigned int hdiv =3D (i =3D=3D 0) ? 1 : info->hdiv;
-		unsigned int vdiv =3D (i =3D=3D 0) ? 1 : info->vdiv;
-		unsigned int aligned_width;
-		unsigned int aligned_height;
-
-		aligned_width =3D ALIGN(width, v4l2_format_block_width(info, i));
-		aligned_height =3D ALIGN(height, v4l2_format_block_height(info, i));
-
-		pixfmt->sizeimage +=3D info->bpp[i] *
-			DIV_ROUND_UP(aligned_width, hdiv) *
-			DIV_ROUND_UP(aligned_height, vdiv) / info->bpp_div[i];
-	}
+	for (i =3D 0; i < info->comp_planes; i++)
+		pixfmt->sizeimage +=3D
+			v4l2_format_plane_size(info, i, width, height);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt);
--=20
2.54.0

