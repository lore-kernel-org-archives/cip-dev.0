Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.160.1797958690810124153
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=EuErseRD;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.19, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k5YWk1Ee2yRu8Qf2YfBBy2STvdEgNv+rV3EmGbs+L6bYtYkZIlT2IpKbhk4YsCy57kPIAFR70WIEO+1PuXM1pF/ccOXLz+yvC6BO+1Nqi2o1rTFKryw/m/U/edi1bZvPTVFxH+/tkGHeBtok5SlegX+e68fPXrQBky6kVCE+mthHiAKulVxG9triY5vStALnFnL4WXbr2G6c8MQOE6+TKktZqMEM//Z2iTPUQI2EwrAIkJa8UCPWb1nnw+TxXAG/0Fcl4pX1Cd2PR8/qDjUGsiKghjQkdGj0OdBibqfE8tlQlNF0tomt/o9zbtXQ9ywxiDzyjafYkjbeTe7iGzYjOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hW4mUxcZvipk2Oqx0HjWxPDPuqMkwlTt695YbQ2tFPI=;
 b=CWratqZW9lPdQibbqJr2bbseRT+3Nd7RgR9JS3bfhT9TlsRiUTNdfGFnfVPXHs4WFflIk8SZwlUgmJpFdNQ6MO7a0AlDHB7ge+io30x426OPk/d32txK/16sf+VsdkYkz08+M64nYEwhVkOSPCeyWN48nJBzLrchY9bDrKL5jtpuPdBI0KrWQYjV6o3/q+RL7HrXqu+Pnj9k+tG2qLNBIK9jj+3woM8yJLQ7QHE1g8fMEOvXpZpw/waherzGBxcdYTJr3Oidj7bYTbZ+5fX2EeFJrc3+B5q9iBfnGPFW4IDXzgwL1L2jXr2OPBC+Bd9CXDkAEJuoGiZOG9ottNu0oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hW4mUxcZvipk2Oqx0HjWxPDPuqMkwlTt695YbQ2tFPI=;
 b=EuErseRD4i+L39t07O+qFhdbST+Qs3f8zzumeTqohWEFSi0XacAjNcBTRLS5teiVvoglZpgmn9YMwT/SRdRW0j53Nc+z4ot8lycnFiJQfiwmqaxzbfhZVBcVEUlHLZOyr52E4ZbtH2HlQE8mv6+TM6RDMhDwSli5h1mKR2o/vO8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:06 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:06 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 03/10] media: v4l2-common: add v4l2_fill_pixfmt_mp_aligned helper
Date: Tue, 22 Dec 2026 17:57:23 +0100
Message-ID: <20261222165730.2453319-4-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: ZR0P278CA0006.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:16::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB12619:EE_
X-MS-Office365-Filtering-Correlation-Id: 269f24da-3068-4c6d-6837-08df604cc000
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261102130727099003|261021123027099003|261026121527099003|261028144727099003|261021135927099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: QE70a/VDx+Rqjt6CWckEqjTtUMk68wOCGgxI9Nel/32pfp6zLdRuNSkNT7SMFJesKr1hckXxOIbQ0jzIkZTc+wPKaN6B23EcaPzcm7sn4tlHo83peJ27wJl4F1epT0362duU184ilweWvGyISq12O0LXCmRcFGCWR7EiU0yUfbJAsIYFtk7y6BJYVmMxiSeQYCsDF+2vdfXxREBstx6DVwjKdRBYXQPg7Qw6nK1C+nxzc9nR7TQKK0p+B2amOkBZDTqFh1kbGb89/9sX2XTHC/vdCIyAMwObSlgqdRc80dBwmjNmL/tcWqwaEZ+Qik5PGSRKST0BzAGyNNS/3a7D+pmwHj3IHJcX0DN9YKZIc0n0EJG/XhnbqMgse9XVfGtl6iGFpCWXFIE2x7iQZvbbzik4jBwB2t5r290rChZmkyskmFv4UIIQOsbzts+Mhg/NfB8X8SStsgI9L9ckETHiMc3VnwKMrVJVd8giOHHf566bRkFrmp1YeMIcuJ7bYqUTyMD8BTceKCX6xu9Xj8e0KAZ5f48TXusyt6GUUxvkMa2w3Cswl3V5kXGk0tyaL0cQuq0zidBxTvs/ue96elGbrynDel93fqvI5XMzqTyPkPZ2nEU/ReueVT28J+aWA8dXB5mP9wkrXFkc9+zIxmDuebX9oaAC9grnd0VR7OhVmXZDprcaKds8yXbGDrvm9LNJYPw0EPB5o2XlHvyG/yYDTx8IYOFvo3uIqFwd86NEVQY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021135927099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kfWo4z7t0a1EyRlb2McVc8I0yKesPsC9XtAKNBG0og6WOfaDJHIOCuCtYQMr?=
 =?us-ascii?Q?P1fMt0u1eRGDJvHThF4hDoEhJM5RyL4jBcZLLmyikJ8NLFXhPaz+DwchhlUM?=
 =?us-ascii?Q?Pl/AlQwXEAIWkO5OsJhmlDoEvDJbbTeFD6LR+v/c1rVcZDL076XvnXU7wwNC?=
 =?us-ascii?Q?QXEkhIzh5FVuWUfMVQe5OJOUNHC+66Jx39kprSkKdOlVg9pHJdN4+BbvaaTb?=
 =?us-ascii?Q?hdEa3Eieq3hcKbzjktzBYmCILcX2es5k4Oly7sJsq72HZVoLsNflFVKz4yxu?=
 =?us-ascii?Q?1R3mtleOQWwneUX9wVOmo1ma0o56sgRm9GOOyjxf1rZJDJWv5Pw/2IASRkh1?=
 =?us-ascii?Q?d3GmqqssDQeTA+FVluoTWWbHthySCneAiJ3HB2hkSRKvpVOxulFE+0zNJxHT?=
 =?us-ascii?Q?jHi3GpQN1CkOGPiIZXQXwqrUJODl1KdGdRbrwkSJZrxikRc2iBd4sOkNg1lj?=
 =?us-ascii?Q?CF8Dl75dcZVpqq90Yemm5fB131164SWYzz++3heOssXmAQMrgM1R4HyL9oUG?=
 =?us-ascii?Q?FnDigKDYBjkJ13CI4YxaV8aIvVaavSOQvIBnIYrvFegs3NBhKuxQE17kTHWs?=
 =?us-ascii?Q?XGml+0qIXRLP5TD5Ljbvmqvbru6BiMecOsBdhzWYfYp2/bBN/Mh/P/nvHmGC?=
 =?us-ascii?Q?dOz4Emx4NyN+zdtneUhZS38v5zZWBh4vfOgFd4ZtIEKuAatdeCooNW/a/YwZ?=
 =?us-ascii?Q?CUcZuQkNSxxAfxcGVOxIPwaJCACZYLKbEn9qTsNRfcN9WQ2kNH4kWIXf/SNT?=
 =?us-ascii?Q?u6Plo+vbf18LXTpCe6+qwOmRgba9FoOmG6yeLgSPEvuWF/cOt5X9GebfNfje?=
 =?us-ascii?Q?a91I2ynfOMD8NJjTkT+RPMZeTCIuvU6ooAvjeP6IZ4ObqAl0X/Gj7XtT5HUW?=
 =?us-ascii?Q?LKjDg1IZ3fXTcYZrBYlYeCksgslO5+nhRoKoC0Mew/CJcBHlZc68SFvg/xDE?=
 =?us-ascii?Q?0/b702Szde2djo/q9wswFTOy51dbkUe7mvqML8DSwEMjcCYlT0fsOTiKLe49?=
 =?us-ascii?Q?1pSd8ZTUUNBW90VMJI5xgLvRBXMuIBRm8qKIsfTg+thb9tXrLHCJkfLqDI8b?=
 =?us-ascii?Q?7iSV5bc1gl2ws6b+R3MVZGyJ8UuZv5MHgusMUYgB679R41yPrwwnMeFOikrK?=
 =?us-ascii?Q?iL277aBSuRromfhckR9pJ27rYbhVmZ9LaPVu0KMpFByNcWK07BnD09owrMA8?=
 =?us-ascii?Q?7bgTmm0OgV4+/x1kbYNLRXJmpd+9hP9pSZbI5bBzMTjmd4a1NM7KZyG6c1B4?=
 =?us-ascii?Q?f8u25YZcoSaYDKg01zlB7HnuSTqVPMUl8eWJE64K/HXb4e0XtHUMiKKexOeh?=
 =?us-ascii?Q?oD1M202X8fx0zcA6B6y8OqoZAaETo7opAiG1WoRASmvgKk29ort6ySG2Y2OZ?=
 =?us-ascii?Q?yZGxEtbjRse1D/a7Lqm3Ipg8KkENgWE5gsFyfOWzbwT4WCyHQamqa6gHmu5m?=
 =?us-ascii?Q?JrLfeDwiy0duk/9ZNpVPy+IrRCKkPsRi6vRn14jGs+i3hVfc9z55HTaMuigj?=
 =?us-ascii?Q?2V8+AtHvvMxYx3M+fuIfi54kTufM5f5gu5fWNJrIOJwxhpAO5Hnkc1Ya77WI?=
 =?us-ascii?Q?cgnM6qcHcJenm810Yw3FRVgd/VnCI6y6rxMLOoUqIUtqqSMof3Ua4wiIJ+lP?=
 =?us-ascii?Q?HEfh4P8Dg5+zxMxw08op/n76QrMhbOtUB1SlfTWjl5xGXtdWY8ZlNxvnPzxU?=
 =?us-ascii?Q?mdEl0RnAt3HSnq80/9qfKhWZ1J3/VfnE9HIqz9EQGUg3WWLmQwz4OTupR4RT?=
 =?us-ascii?Q?aQIA6lUeng+7Iz19/AR2CWrjDjFoNSGNNbMumBfqv/+ZpDHuDrmH?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 269f24da-3068-4c6d-6837-08df604cc000
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:06.7794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MX9cSo/yB1SAS5JPrGKTownlzDYrOxfiR2SslJuFiYb/J5SXUcCn2kPtHlFmCpRW5JFUe3qqBEiSuVz6jHMb+MCIw2SJHAv6KwZEKSY1KW6A9Bjrvto59h/eUfWzEsam
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25465

From: Sven P=C3=BCschel <s.pueschel@pengutronix.de>

commit 2c225846271fc6b4f7e2a34271ebe828ed461772 upstream.

Add a v4l2_fill_pixfmt_mp_aligned helper which allows the user to
specify a custom stride alignment in bytes. This is necessary for
hardware like the Rockchip RGA3, which requires the stride value to be
aligned to a 16 bytes boundary.

The code makes some assumptions about the v4l2 format to simplify the
calculation. They currently hold for all known v4l2 formats.

v4l2_format_plane_stride uses an unsigned int as argument type to avoid
the later multiplication from overflowing the u8 value. All other places
use u8, as no practical use cases for a larger alignment are known at
the moment.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Signed-off-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 56 +++++++++++++++++++++------
 include/media/v4l2-common.h           |  4 ++
 2 files changed, 48 insertions(+), 12 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index c42e5174bc2a..7e69a76d33b8 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -339,14 +339,33 @@ static inline unsigned int v4l2_format_block_height(c=
onst struct v4l2_format_inf
 }
=20
 static inline unsigned int v4l2_format_plane_stride(const struct v4l2_form=
at_info *info, int plane,
-						    unsigned int width)
+						    unsigned int width, unsigned int byte_alignment)
 {
 	unsigned int hdiv =3D plane ? info->hdiv : 1;
 	unsigned int aligned_width =3D
 		ALIGN(width, v4l2_format_block_width(info, plane));
=20
-	return DIV_ROUND_UP(aligned_width, hdiv) *
-	       info->bpp[plane] / info->bpp_div[plane];
+	/*
+	 * Formats with a single memory plane derive the stride of the
+	 * other planes from the y stride. To avoid hardware or software
+	 * deriving a different stride for the composite plane,
+	 * multiply the alignment accordingly.
+	 *
+	 * It assumes the following format properties:
+	 * - bpp_div[0] =3D=3D bpp_div[1]
+	 * - The multiplication factor doesn't differ between the non y planes
+	 * - The multiplication factor is a power of 2
+	 */
+	if (info->mem_planes =3D=3D 1 && info->comp_planes > 1) {
+		if (plane =3D=3D 0)
+			byte_alignment *=3D DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1=
]);
+		else
+			byte_alignment *=3D DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0=
]);
+	}
+
+	return ALIGN(DIV_ROUND_UP(aligned_width, hdiv) * info->bpp[plane] /
+			     info->bpp_div[plane],
+		     byte_alignment);
 }
=20
 static inline unsigned int v4l2_format_plane_height(const struct v4l2_form=
at_info *info, int plane,
@@ -360,9 +379,10 @@ static inline unsigned int v4l2_format_plane_height(co=
nst struct v4l2_format_inf
 }
=20
 static inline unsigned int v4l2_format_plane_size(const struct v4l2_format=
_info *info, int plane,
-						  unsigned int width, unsigned int height)
+						  unsigned int width, unsigned int height,
+						  u8 stride_alignment)
 {
-	return v4l2_format_plane_stride(info, plane, width) *
+	return v4l2_format_plane_stride(info, plane, width, stride_alignment) *
 	       v4l2_format_plane_height(info, plane, height);
 }
=20
@@ -383,8 +403,9 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *he=
ight,
 }
 EXPORT_SYMBOL_GPL(v4l2_apply_frmsize_constraints);
=20
-int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
-			u32 pixelformat, u32 width, u32 height)
+int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
+				u32 pixelformat, u32 width, u32 height,
+				u8 stride_alignment)
 {
 	const struct v4l2_format_info *info;
 	struct v4l2_plane_pix_format *plane;
@@ -401,23 +422,34 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane=
 *pixfmt,
=20
 	if (info->mem_planes =3D=3D 1) {
 		plane =3D &pixfmt->plane_fmt[0];
-		plane->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
+		plane->bytesperline =3D v4l2_format_plane_stride(info, 0, width,
+							       stride_alignment);
 		plane->sizeimage =3D 0;
=20
 		for (i =3D 0; i < info->comp_planes; i++)
 			plane->sizeimage +=3D
-				v4l2_format_plane_size(info, i, width, height);
+				v4l2_format_plane_size(info, i, width, height,
+						       stride_alignment);
 	} else {
 		for (i =3D 0; i < info->comp_planes; i++) {
 			plane =3D &pixfmt->plane_fmt[i];
 			plane->bytesperline =3D
-				v4l2_format_plane_stride(info, i, width);
+				v4l2_format_plane_stride(info, i, width,
+							 stride_alignment);
 			plane->sizeimage =3D plane->bytesperline *
 				v4l2_format_plane_height(info, i, height);
 		}
 	}
 	return 0;
 }
+EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
+
+int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
+			u32 pixelformat, u32 width, u32 height)
+{
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat,
+					   width, height, 1);
+}
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp);
=20
 int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
@@ -437,12 +469,12 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
u32 pixelformat,
 	pixfmt->width =3D width;
 	pixfmt->height =3D height;
 	pixfmt->pixelformat =3D pixelformat;
-	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
+	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width, 1);
 	pixfmt->sizeimage =3D 0;
=20
 	for (i =3D 0; i < info->comp_planes; i++)
 		pixfmt->sizeimage +=3D
-			v4l2_format_plane_size(info, i, width, height);
+			v4l2_format_plane_size(info, i, width, height, 1);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index d278836fd9cb..01e9e17e1c97 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -521,6 +521,10 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u=
32 pixelformat,
 		     u32 width, u32 height);
 int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt, u32 pixelfo=
rmat,
 			u32 width, u32 height);
+/* @stride_alignment is a power of 2 value in bytes */
+int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
+				u32 pixelformat, u32 width, u32 height,
+				u8 stride_alignment);
=20
 /**
  * v4l2_get_link_freq - Get link rate from transmitter
--=20
2.54.0

