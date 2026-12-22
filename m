Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.14])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.176.1797958699738433139
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=X7C7SMC2;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.14, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RzPE8Ca4TauZ5QVFKf6Jm4Zf8/WlSy3S027fs6LVUTIjQPfdgCoJ4GD6usTLhwIbDnlYVVilR+ILpkEkNheBjd/CexmF4eyF1iKgDIi3wjPpIbnSr7rnlJr670yGFbQzDpo31TydUjnDL1w4KnTfwn83HNAvwRieEfxxFos+gz/bn4FPsrcArjAfre9KM4bQ2IHU0nwzOUlKlP/eUiet6jo/T57+AEGU5Cb1989I9X9BFQlyXLl92/6fCKxtH9sn1mDO351gMK2BMyVn6GO70p2WGi0qX1qxD04MEVMkhMzpFH3wTYHSYBJ76kgf6s/yiVswHtF1sOPfx5GBU2QqFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gw0/vcToSe3xFJfSlBbFZS++PmZaIQz4lHT/Y8EprHk=;
 b=nXNJ9KP+PnnTWQ8JUKxHJXeIVwkkdSO7FtwmEPf/FF8ZS557B9BcGbckZwZip+CBOCFPQdBbRYt2wq0bZ7FV/E86XS5vt9I9Gjz8V/8CeuwBy/CH6xjH8o3jMe6pyc+uuLptrVJOSgo3scxBJg6kVivZzVDXWCLsGwhPXb9pXCMQRasiZyXM4cjUftv4iufTi7mhgh6NsyccI2SZzlubihpF8OWGsJkNRPJ7JhvunHyfvPDnStrhs4LxwgRvyRz8XrXb9yo83CU03CBogFaQhv50sDXlC8BAvFjHMLtfkTauiEkeARDr3rezUw+4+wagETw1UxFmM3kY+QNfKfNaHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gw0/vcToSe3xFJfSlBbFZS++PmZaIQz4lHT/Y8EprHk=;
 b=X7C7SMC2W3SCXOqq3lDkP1d7zfpJt/TQvvxdsN4H2NrnpMZtSuuQ+rSHmEnk6eVozBagxzQc68mNzKezxvhFgDYbxtL3JDVjwIK/IwxX5jCuxonL6c06TtQAObF06Z5qBpdjtt6fVHJuLGWO1dxYF+BQkk+ToQJXNRHmLNoJcMQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:18 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:18 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 07/10] media: v4l2-common: Add v4l2_fill_pixfmt_aligned() helper
Date: Tue, 22 Dec 2026 17:57:27 +0100
Message-ID: <20261222165730.2453319-8-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 23f7155b-1974-41a5-d4a0-08df604cc736
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261102130727099003|261021123027099003|261026121527099003|261028144727099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: arbH2rg6WHanddgY1rwIIV9BGEWIZIOxsuYfXY3oJZ2Ix95LcGrczr9ZzACK4VDIV2cw77rrmvX7b1I0+4sTah95jvpsvX7fkdNmchuDc9s39zd29EMLgxTHabsqR+CH9b/OBvsa42+GL2iP1Wyua01Aa9Lbdv6+HkFaTeuOKjX3LT71bkGbiPrmugqt8fL6aIoB6Jl4lDktMM3ekySSkExPl4GTWSZ0YjalEID2GEOLJR6eu7DHvfHuDAkOlDrxipba4gDf5xw/f3BTyqbaDr3dcDWJWogdVzJ1Q71CUqsD/8QoUuEfJSK6dvWz7RdvvWTpbJCuiXmVYq640jqDBWHUDfr5u5j4Ms/yrFGXWfSZDz2y1m+s08ocSk5PjMWsgcpOOs+9TTSIv5nH91A30nyr1jAA/ssgx7fqmtqmWJb7bipqJnIvuodUKp7/3PnPi0mYuzT/ckZmttpiKrYxnlAKUAiLMEUWi1/0eOIkmPnDOm6NzA0MWxmI9cEl4iaqq3YNYclHvBYgHrD+uVxf5ojaQiGlIysjv1Cto77Zb0DWT1Lh/5IPq9mh3liL8TNEzO0zM0blAvMEVNIqjel4jGmzK/acOWjOKXXU5eqsB3DioKmNLRF0CfRo0liay5HPSpX+eLIeVZ2vRnKw6g6g89JfAPDh5mmzEWucc2WZ7UHE+fygeej6cCAfivnIYeBTwTRwSCyRFkmtB+Kkd1vACFcWIKMUTnY4o99BXzVk/tU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?R8i+hBU1WAvvEUd0ONS5VSfhrSe16c1bmVCXCjwR3CGWf3MqqUCXHsdrjr0j?=
 =?us-ascii?Q?Cl0uFc36hpbGViy3exy7wUEuYfl9aXmNsmptiEtjPBUdZsMi5mFsGMiJEwUr?=
 =?us-ascii?Q?TYERn78cC5Os9jGxoYurpTwPJErkiw8tAKPXhXe6rl3kHO7cl6CJiDfatTSz?=
 =?us-ascii?Q?oI+Tf4rzUBGvxNpzIeFvkHUT+zLpbX4mypr95aAF3N5DkxFvYWFBHpHreekC?=
 =?us-ascii?Q?CmhHo5vD/zC7LwkF6mFgwtBu1D6Rckch4WDWe18ysffBWi4g90FaEgZhPKrf?=
 =?us-ascii?Q?KCKTwsjsmWKtLZ6hfrMsbeijCJau/G4bw3QKE4zdItyK+tP6DfU8DUjuuAv6?=
 =?us-ascii?Q?OzL3/Q+6YZt6AFxy6EaOvgoruXRAC3H3OTtBTt4TDe0nx2HsQwWDyqctD5Bg?=
 =?us-ascii?Q?elbvWq2b1ZY0ODpzO1WY4lmQ8aWyoaqRyWlCIr+HeSdJ7m6jWiiszRMeJfxq?=
 =?us-ascii?Q?YpqXIuTIA/27O1bCXLKyqy1pG2ZjekKMxcvhGP12WSHbnC4WTigAvbyAvl2Z?=
 =?us-ascii?Q?P38CNF5Meg226LapzgOHocqD6+n41LseLtn+r1HJoT9JAaFFtI9uerrxt3V/?=
 =?us-ascii?Q?yOFhVhhoIQMDw9v2VZEvg5tOF293JF7tFOabbqflrxQPHX9YlxgalbGVNp8g?=
 =?us-ascii?Q?mRE4P3jmQs9FC9EB5v91jkCitNbjnFisALgJpEtDWQSndKrFL5RggulZX/9y?=
 =?us-ascii?Q?pLdUOCVMY5I3zAEScPLN60/AXRw0GcKi/3kAI/slDmQVsqqJFwv9DKERErN0?=
 =?us-ascii?Q?jdz+QrZi53A0rJ2EPP0Bo4pZXR10I3Z1rwd35zXVbtd5KXJp82kf5eIA61c6?=
 =?us-ascii?Q?KWXBJ24hqfLX0FpS3kJMavLZtu+0Fxt386tsIrGkNu9y0M9TfR/QkOg6ymR2?=
 =?us-ascii?Q?YnVVXUusHYlfRD4ckKtyoQSlK+smLJScpejEbpxZO5ZSMxGaZZRQyWWYAqQp?=
 =?us-ascii?Q?SpNQ3wRxqLY+96Dupg7XIcoBH2+f2kza3rAGfj5CsPRR784VENCU1WLnXbnM?=
 =?us-ascii?Q?dRvu6Tg+h+MkHAFirJ57MQvH9jXe0Cx3vGfuUt/zXmZjwccKAXCGrLeeXKue?=
 =?us-ascii?Q?81ttLesK4XF1TuY7dL1PCq5wTlWP/V6Kcr9Ef6AFJ2MJHLEUpCyng9+Dnlrt?=
 =?us-ascii?Q?ZQJeceTrB3Ms2ybur+WaBhBnZ6EUMQMXK+rMCnMIDqqSyAmOzgtXvQDAlrzR?=
 =?us-ascii?Q?0pfLNESYO4hSw02+1uZXfDQkZoKLyjxrbX5Edt0aWMOWu1Ip6HZCGpJCps/v?=
 =?us-ascii?Q?lMY/Ewm01tGEpgCdnz0LlAV82YeDcjTzsGsJh7lG2lzoRFpiR7CrlG1NrVrw?=
 =?us-ascii?Q?Jvg7FrPowuJ3ybzSO/sJUO4qe6ILLDJTdxlNz+3QRDBs5KjtApAZhyHDlAWR?=
 =?us-ascii?Q?qrGJPgFQobQ++QfNar4ziNsR4873WQrPuPzimza4AhrvVyiKPS/J3gex/Nd+?=
 =?us-ascii?Q?1r+qlTwPjxuKJqcfgDKp6m5XXWwq4H7lbpjpCL0b+Re9IVXTJMoGNeUSQLFx?=
 =?us-ascii?Q?0YKi5uvvJ8hTLgmo3MDIibXWGMjEQtXiuqLmKYdpl2Mqzlb7KNKczauj4r1X?=
 =?us-ascii?Q?eELjt1zdQMmCKp8SQDAmhz9iy6JSh73f2AAlbTkOkVSq4zvDmaodnhJHZbyT?=
 =?us-ascii?Q?PtRLsiVegT+jLyWQ4PcjqJL23bkOLWMy2CGwFN5URaqs4qkIvZuET7uXHyTH?=
 =?us-ascii?Q?2E6bUZQCnjJXzs6x7HM0BD4rUD0zDYirRnd4bOue1kjgdYRB+HWvVkEtU7aW?=
 =?us-ascii?Q?gl8XxtuXm8lVPqI/33aqN+kpDyw5me/lS++FAHsOuUyyaFlsNzfo?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23f7155b-1974-41a5-d4a0-08df604cc736
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:18.8729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BWVyh0+RVBcj7EC0Em2znoVtPN+4fMYocPgqYWT4pcXoyblQCD6fAV6qk8Ah7OhYIbekuljHtcCMk9yKd4AVuz1EZ3n9x1po4gOW+CcstqljT/uSsNJN3DpjPlLG/+XC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25469

commit 9dd982125dced7e166ee64643d5776abfd66f8c2 upstream.

Add v4l2_fill_pixfmt_aligned(), a variant of v4l2_fill_pixfmt()
that accepts a stride_alignment parameter, mirroring the existing
v4l2_fill_pixfmt_mp() / v4l2_fill_pixfmt_mp_aligned() pair.

v4l2_fill_pixfmt() is refactored to call v4l2_fill_pixfmt_aligned()
with stride_alignment=3D1, preserving its existing behaviour.

The new helper is needed by drivers whose DMA engine requires the
line stride to be a multiple of a specific value, such as the
Renesas RZ/G3E CRU which requires 128-byte alignment.

Reviewed-by: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 12 +++++----
 include/media/v4l2-common.h           | 38 +++++++++++++++++++++++++--
 2 files changed, 43 insertions(+), 7 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index ec542e15f0e5..10a10c9882dd 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -444,8 +444,8 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_=
mplane *pixfmt,
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
=20
-int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
-		     u32 width, u32 height)
+int v4l2_fill_pixfmt_aligned(struct v4l2_pix_format *pixfmt, u32 pixelform=
at,
+			     u32 width, u32 height, u8 stride_alignment)
 {
 	const struct v4l2_format_info *info;
 	int i;
@@ -461,15 +461,17 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
u32 pixelformat,
 	pixfmt->width =3D width;
 	pixfmt->height =3D height;
 	pixfmt->pixelformat =3D pixelformat;
-	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width, 1);
+	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width,
+							stride_alignment);
 	pixfmt->sizeimage =3D 0;
=20
 	for (i =3D 0; i < info->comp_planes; i++)
 		pixfmt->sizeimage +=3D
-			v4l2_format_plane_size(info, i, width, height, 1);
+			v4l2_format_plane_size(info, i, width, height,
+					       stride_alignment);
 	return 0;
 }
-EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt);
+EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_aligned);
=20
 s64 v4l2_get_link_freq(struct v4l2_ctrl_handler *handler, unsigned int mul=
,
 		       unsigned int div)
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 4b588fd900e3..54cf60cb0e41 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -517,8 +517,42 @@ static inline bool v4l2_is_format_bayer(const struct v=
4l2_format_info *f)
 const struct v4l2_format_info *v4l2_format_info(u32 format);
 void v4l2_apply_frmsize_constraints(u32 *width, u32 *height,
 				    const struct v4l2_frmsize_stepwise *frmsize);
-int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
-		     u32 width, u32 height);
+
+/**
+ * v4l2_fill_pixfmt_aligned - Fill in a &struct v4l2_pix_format with strid=
e
+ *	alignment requirements
+ *
+ * @pixfmt: pointer to the &struct v4l2_pix_format to be filled
+ * @pixelformat: the V4L2 pixel format (V4L2_PIX_FMT_*)
+ * @width: image width in pixels
+ * @height: image height in pixels
+ * @stride_alignment: stride alignment in bytes, must be a power of 2
+ *
+ * Fills all fields of @pixfmt for the given pixel format, dimensions, and
+ * stride alignment. Only formats stored in a single memory plane are
+ * supported; returns -EINVAL for multi-memory-plane formats.
+ *
+ * @pixfmt->bytesperline is set to the stride of the primary (plane 0) pla=
ne,
+ * rounded up to a multiple of @stride_alignment. For formats that store
+ * multiple component planes in a single memory buffer (e.g. YUV420), the
+ * alignment applied to each component plane's stride is scaled relative t=
o
+ * @stride_alignment so that the chroma stride remains consistently deriva=
ble
+ * from the luma stride. @pixfmt->bytesperline therefore reflects only the
+ * primary plane stride.
+ *
+ * @pixfmt->sizeimage is set to the total size in bytes of all planes.
+ *
+ * Return: 0 on success, -EINVAL if @pixelformat is unknown or uses multip=
le
+ * memory planes.
+ */
+int v4l2_fill_pixfmt_aligned(struct v4l2_pix_format *pixfmt, u32 pixelform=
at,
+			     u32 width, u32 height, u8 stride_alignment);
+
+static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
+				   u32 pixelformat, u32 width, u32 height)
+{
+	return v4l2_fill_pixfmt_aligned(pixfmt, pixelformat, width, height, 1);
+}
=20
 /* @stride_alignment is a power of 2 value in bytes */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
--=20
2.54.0

