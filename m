Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.7])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.217.1797958791646017625
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=Nh55JHLi;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.7, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PQAs0Pn9HgW3DL4DSgMJ6JYpNTeRNkKUhhGgv266ha7J9p0QmQkFPf/yEIzT7Vuqg+Rw2MaCKrGGnJ4iK0vGoVuN8yE3rdIMJCgCf0VpMMlV+FPQE4XKtfx39soNPBTLfhMxMN8e/8ROcpdmQbNj59R7Et066sSugmj1ysgTtDpajpXYICbX2RibFbBo7PAX1IHRdx0DPt+Exdy8yYnKaU1QGuxzGDSVLdPtMNVZsMYbzT0y/veLqxDqr/vFX3VXAJPOURzPjfqxo4ofkJgqncHoHQuErQ5LKVXQDYxaYATko6CejlonVetV+XmooZr1fGK3lknCvaN/IcLuwTLCQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MWABqREgKQc+RjmYjWokwkYw5GzInO7nAMkQZ6irqos=;
 b=Qm7cZ5kzJlXONqFMxb5P4Om9zlHHReu0tGGiS6A0ICnlmPLON+j6PyNISEofGzFLU/hgCBXHunIY/77pyMxKb+SQRcl3alTWJ72bapCEYR53b1R3A0VT7fRNhhbfEYktOcYqk1dZfuiO67nkX1TnLCF5J8gRUiUaCmFRQWdCm48lY7pwyNYHSp50sla69uAl1gFcwG3bNMwbZun1ANzR4AtS+x6Q64K/PBIcQtPuKrQKaCltUjAOjdUTS2sNPqiXwgBocDwrmnBQSi/BW84Ey3yUbX8fnKdPo1vkAVaRw0izQONYOEVtDgekjroZ8Q5qZMVOjXLyZq4z6AGOfdzPQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MWABqREgKQc+RjmYjWokwkYw5GzInO7nAMkQZ6irqos=;
 b=Nh55JHLi64mRGk1Am5heqmz/j5zCtlZnhKwcEVIU8YA9QQRJ8jcNKeuCmzAtL8iuilGAmtpBWaNaKHdw2jiE2T7OXKbO/ZWvBGWfhaNSL33MELtww9NMU93aLJFaw6bqZ0gaVsIYh+A3iK4BUVi/VR8suSeDDY3rRlzwVxAyoXU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:49 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:49 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 5/8] media: v4l2-common: Add v4l2_fill_pixfmt_aligned() helper
Date: Tue, 22 Dec 2026 17:59:02 +0100
Message-ID: <20261222165905.2453505-6-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0439.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::12) To TY7PR01MB045388.jpnprd01.prod.outlook.com
 (2603:1096:403:405::18)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSAPR01MB7398:EE_
X-MS-Office365-Filtering-Correlation-Id: 23292a73-34d4-4f89-c1a4-08df604cfd39
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: oRpO8HB9C6nYw9G7MHn73vzc5w5OwO6juj0fl2qBEJQAiPT8RtbjRbyTx2p4Y3AlahmmXOCvLEXFpCIaD66mJAzG+w7E4jgUeV93PnNmEajzbBS1ItNGcvIHUvJq/CeM910Im4pqpXUgn0zVb3+K1yLnEuUDFHjVNWm//yv7Bh8KZ54y24ZEyJpALsIdgT9GrnPT7j7dzeZ5Z8YXmJ3eZUBsMZxNqzgCODLSnxQxJlN5MIB1BKUZ94aMWOQLEsYqDCGDnKdnasV4O3ywdf8SFqgZQUGDgtoigxjK+vw1+pDyCqj0w9Z91Ct/MulQtkXZbR6xWmBixAYUK7T3ym4Cfh3ArwX+SkOaIOylqCimLTpwnFNwfq6CgxGDcJenVJZL43umFFYFKpIDg2GZfs5dp985PHdBnBy0vl5L8C5CzuBGki5II6JmrkqVI1J/8P/+w32wfNI9XVT672a0NLr+HVf6qA/MFdZ7OjmXTzCQqIPlcr9BM/EUpo1JLXOG8uYcpcaH2T8eLfHZWA72L+qv6RPnt3Yd0U4DYEROcXstNXfElqjO4lCswJ4ilfjK1GgXxT6Y+k2Y2FySJQ2C44gnBW2Wqta6bzZYKVnni2R61pMraDtC5qetiNxx/W1jYL/ahYZx3o0g36hPO8pAW8ctzl5QQc22uYrxsCnQYhSzqxqJlKDzNYxYxanrIiv+79xKvyktd7IIyZMVzyBAyZ0UAuExiURmEGr3St/vrn45VJI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qqPwFAKEbJanmpNE2016/fg/wLHqmLxY5RuLTP4dWB2E8nkOXtV0EIv0XvPJ?=
 =?us-ascii?Q?c51oqdDkEfMMUy2uuDwQYIpabZaD6/enqosOEr91UulKYofnBLdlMa/lnr4C?=
 =?us-ascii?Q?lTmqd5DkZYOY26JPoBElHTUZ775tTsTh62tKlGVjrhwWmNdbuqp5VznXzwIK?=
 =?us-ascii?Q?u0xCIj4cujLz9I7ktwFf8neNBCtLOMmfFLfXyUESmtZ55NNPMsUopaOLG6Jk?=
 =?us-ascii?Q?0FkR6++JPmhyZHvUOxzFSxUlo6JUectdMqoxbGz0SXDqi41fg0ntIZdYrL7i?=
 =?us-ascii?Q?Zgoarv3d2q8rpEQXOieGxB6DUP8xfiDtD9dtwlc3MwaLZzVR4Zx3DXqESb23?=
 =?us-ascii?Q?GUFNuf6hvmRm4C7Oh+3lcY6AV6/4w2vmEfx8en7RaiWzooVDDPC4OHZsIi3W?=
 =?us-ascii?Q?isN8eTwC3YpqlLnSQ4rohNxEgDzLTzmvSWBCFhuGOX/JKi1aEfgJ7MYSqEio?=
 =?us-ascii?Q?PINk8Gejr85viVuwDnUHBVAvA9C81r6gg6OBoo5yyaR3Tn+64tkWo8S6bsQW?=
 =?us-ascii?Q?boQ7tZd3OP9bdaMO09V4wbHM9yOBMZESQt0vZzJxLyFkaj7ybGrdxylKOw+7?=
 =?us-ascii?Q?U3Wm2KdyOR8yW0RvkYLHzMTRzjE4+SbYw5BryaDu4J6L/q3OIDZtmnr59wl+?=
 =?us-ascii?Q?AnQF+jQbl1ydGQwVK3dZaTPF62s9whJe2QrHYEi/6ISL2ASw5Vvnb9THIWtb?=
 =?us-ascii?Q?J5diRPNltIIlPb3OJ9UBFTB3qz2WKR5f1k1tv8Nm6UaetjKZhiRSYBKDPzWn?=
 =?us-ascii?Q?rvciTk3247NG+K2YApegjYZ9EnwStxuu67TLvXUxtBgiT4TLGeG45rEKKNft?=
 =?us-ascii?Q?fXythEPdE1uu2seM2hf2UnGPVbjvc6K1DSSSE4fJOkl9JSWMQM1+HMkkdGGO?=
 =?us-ascii?Q?NtOqYAa97a4S1EsoKxolK9ouCOk/ta+i5+TWMMywQVoFQ0wmD/YlcA04QlwF?=
 =?us-ascii?Q?wejIzwIpO8PAVNqBkFFy0woRSsOTsaXrC3K+Jf/q4gpsOY4S0oyIg/fVgxTH?=
 =?us-ascii?Q?qzX1uWo7mb8S08n8ZCUDc1f96xBYSh/292zDcDkHqsga9TOsXj0PW80l1Te7?=
 =?us-ascii?Q?XKydLiA0RC4mo/XzWe3RKb/q/jyZy/CjKkVjfhXleFtqbYJ1ylE0RUPLU4c1?=
 =?us-ascii?Q?64kA8yuFYoSYM99Vr9Lv6l68ZEwdWUa1glJ3DvQBXvtanTxRHQLEYAJEuAE2?=
 =?us-ascii?Q?PNmpL4urQLmhp6l5QzDf+46/5hqt5gxmdemnk+BVkal0dAk278wQOPghyre9?=
 =?us-ascii?Q?vsF4V/6t4oNO9jAYk2ldkCH5BM9/b+z3DN0wiYegStz+2lOvQnPFLLDz8J59?=
 =?us-ascii?Q?eFu0PW0vAueiF2zX4pA9NhdcsLC+6I89UoezVq0N/q+k1pTnkRgJm14Syg41?=
 =?us-ascii?Q?7ZxeMxKbnNYg95gKlPcCgljG6IVFhKPEZnFRB56WwKna9shMYfWTy2r+DDjC?=
 =?us-ascii?Q?tCHbrNp1sD2raqCd+TzdmEpQnVmIRH9Kpypu/ahgbO0DCh2GNmc4GC926AmK?=
 =?us-ascii?Q?xtSKzX7KIiekpGV0gdNY1JS4jhiKBpUZQq9X/w+cTe+ax+B51cvdSZO8aB3g?=
 =?us-ascii?Q?oMBhTztp7Ya1+1wWD/tqOBdX7vm3piU7ukdzQLYfl0Ke4EbTRWYZ7eqOWVs8?=
 =?us-ascii?Q?ghptbl3AIQwLmiY6kylu5WTVfL3BoZrwuqjrQhFlcfsLU5Nl8wHplXgE+CG8?=
 =?us-ascii?Q?ahtk2eFFRoM7q7ikuR8mBC4UGfTtxUqEtMIZ+lakwU24/ykdpF5UPxjqJYtj?=
 =?us-ascii?Q?AQAVdmfiJgQQYHEv6VgtlvO5vge33B2uygFP8jgsWAhgAKsJDH7z?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23292a73-34d4-4f89-c1a4-08df604cfd39
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:49.6037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bApblX8Xt5JVOiCYRultjJXjNf/ovWV8N3Al9lDXESs7Hm9M1BEIOl8l1NRdUDdYQlvv5M7N/pfZcNI/qti+yIr4bbQkILRVBYWeshWLjM7cmFWp/I1ahws7hc6P47n7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:59 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25478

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
index ca4ab9cb5532..ca7e3933bd59 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -473,8 +473,8 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_=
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
@@ -490,15 +490,17 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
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
index 82bbd56e8c1d..b105825bdb52 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -518,8 +518,42 @@ static inline bool v4l2_is_format_bayer(const struct v=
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

