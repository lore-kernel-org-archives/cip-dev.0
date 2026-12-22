Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.8])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.201.1797958778463981380
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=oScbEq2n;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.8, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W5JbHYP5ckHnE9A6l+6R9Xkgi/PmTnH3o4v+PJjHXrfON3kGuwVwKg8g8jhuzU98javsy8q/ww/UkIPVGf3eg8zTMBmdIKGH+neAI+YFmFisjOTKTSRcSOtlFgBhczL1+syNEH2QF96epxdrrk7x9v7FSaZbyZSvB8iGkz/Oa0HSmtMo8eVSwfrrHaZWDtrkj4+vlHuJzCuKsD3DUilY4BbZWBOWGNmOC6ndYIPqbtH07pHPl0rWQAsiu4IJ9eToegfJqo+ICUC2I70JW88Oc3OMIQ23pEiGJo9ZNycehu0TYfzhiCwYacvAf7ng09RfqzZeI6wf6n4FImwr4ayzrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iCukdu/TrlLza3l/ZLkXOAcYSuhXP0TaKKfhKr2OE8U=;
 b=M5tF8I37CKt12fwubR9dKtXgQjGMPi/kEW/6+kmyusmqKZ61u9tOGeV68r0HLhmEQ97jFjFkjsoQ+Vn4EHvcZs11ujSNTCy2Zt3+Tt0A0cKovdt4G3rKROIGKkkxtXOrKWeaHkRCf/FFIIe6KYJ9DOCCXZK/O8hg9WbdEnkj+plmepP5HLgCMpKR+EBChKI3S6xmwKbNv3wwAuTiS+irAV2GrgizhoTnX0phM9Z1sRp2UzKN/K6K9VnH46e95r7OKbDc42cvZlis9A+QWNOVl19m5a2kkxtLOvkI4/tifdMzDBolFBSRhSDZViXJsgzAlJE7A4/Ok2fQyRxD9yqO8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iCukdu/TrlLza3l/ZLkXOAcYSuhXP0TaKKfhKr2OE8U=;
 b=oScbEq2nUfHqOcezaGeNmnNsCI+xdckmYZmmfUmiHCPdCDgDBddwzDBSHTX4yF0lMSvkYl/5MAC2hg4LFzijQntccqqCS9Yto5AEVHbt8itss3Waq+v1Zk9Mrp1v1amHuAAwoq9rDD7D6stlBvUEik/ITcQj1PBq5agFQO87MyQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:36 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:36 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 1/8] media: v4l2-common: Add helpers to calculate bytesperline and sizeimage
Date: Tue, 22 Dec 2026 17:58:58 +0100
Message-ID: <20261222165905.2453505-2-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0ff376f4-c4e3-42d7-4080-08df604cf5c9
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: Z9I4Yix25/TfXpom0A5y7S76TX8dQl0v9FqJcpS+tpau93pk9XUqowlrF7ZUkRyA4EVQUIWxbE6+z0NcjOvVWT01XtXjne3oPqKAmZzn4PSDXxkOYjDTPNLAh28cxkftDu5zWeZ3Cz2JRNXzD/DKdBPk8hWxC52xhlQVkvlbYlwAYrF63f4pI8kQxeZBdkDa3EpxtHoWJq63INQA6AdzO5KNDWwd9uLfvOF4Gync3b4OJT3+aRAO/p8VaX96EqcLIh1Zxk0YbXVHfEh2xMWZgZB5t6oRyJ50Gd/+gVPeANnJiPu3nD9IAPhfy5m9PFfS5Tl3U6lc9jyzpKsCwOJ6LnwLOBTlAZs3n8E7FDKGvgPtyTqWbsKbRFhI/iV0J6sB1/B5aBBAfwKOH/HXJiVPkQsEYUtVlm7uEFdNmFwC+e0GoNvnWj89a6fP8kIBh3sQArWTrV63yxf9MwGNNxpxC6VlgbPbjVlGWsmoj4bxTpEpn+gXLYO7Q0bNDN7lxkmH3Rd/McplnXGA6RS/HZq6Hb4KyKQtpRNcQWCBITK4Rk8jBe8Ogiv9WFh6ZdK3T84kIp+2nbkepjPm2/ToC70Gp/l70SRnNNnuscztZargF7cy/Hc0WZqmtuCadh96QwPlqnwI7HddmwDdZk6/vEBi/NqUpRKNdu5LbBl9xLE37uA76t0iTlrIC0VAEjT0GSiCrsrM/l3rDNIKSLfMfcl/KE1cfgVK+JJOWQpLnf6BXHA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rPJcZA/0emkrPk/dqyRVb2mlz7Wpv8asEe/jUs+gRI8lX4UFCDaXD986Cd/f?=
 =?us-ascii?Q?tODmNBWu2S6tznxzppRhXXueSOvSBexIsFbqTWT8R4Ef747pZE1gEkCnD65H?=
 =?us-ascii?Q?4e67ABu256iXj28Lh1526IV0POmPLAEzJJ1OJUdtNtW9NGa6Yq7WIPA1ksx2?=
 =?us-ascii?Q?7qtX2inO/2Ieg4iz7kY1B+iTk4dPoJitFp5bsMtbahnj4+sL7WxcMBECMXJ0?=
 =?us-ascii?Q?PM31P8of8Nv5USq4+9OPEA6pF8bQMYSdZHPX886vQbg73MuRvacbE/y0jm//?=
 =?us-ascii?Q?rQcN0njoZl1g9VdYMvu9A+bTiQglEJu7nhi0dWamgC1KHgWyIfE2ifZn4bOX?=
 =?us-ascii?Q?WVG8YnpZcN0a8S81kmgZVtiOZoEOXraxxPoDPl/jFt+TqAFBoy82SkRn8ENl?=
 =?us-ascii?Q?tiDm1XEldlaPBhlQQI807bDRh1C5GzY3LltnqbDe4rjUvoIIvXw/QssOQihT?=
 =?us-ascii?Q?GLHMy3RVugOjTV4d6VMJsO+naRWojq87hmj2NnKEDX+myO1H8jBmIIrIJVri?=
 =?us-ascii?Q?7TI7WKVVERljayheV0/ni8OBUO1dXzNMmfH8GlgkGN5iWAYVT/CUqwgxzMlz?=
 =?us-ascii?Q?UZZKVO/c19R8Raqsw/qT4l2Qn2GMQ8e676/h+xQegwjqPV1rH5AFyueKMIc0?=
 =?us-ascii?Q?L4Lf3ToVYkfdFtqUVPUTiMZ54m/gQoMOvGMtDsdc2CmVdMeo2w9xE8itAjLc?=
 =?us-ascii?Q?QXbfpwuuh/l7IWlS57zNad0YtNpLixe94GmbiM+LIOywhl3OsW0gto5bz0wk?=
 =?us-ascii?Q?8/v9QwcT3NTMpSuk26AlOJJll20Xz54iEoSwBHy6ZCDIQr8xJ3geF5IZom02?=
 =?us-ascii?Q?K2VCZFlwmuif0VZ5uB+DyWEeHj69AZ0ocyxHSMDPKXni9lj9uCqYY1Ndubpg?=
 =?us-ascii?Q?jfA/BA5A3cKNzK1ZY4PTfizK7G1Cefh7CeTQBoYftzKxrTUbiXf/4z4pK1Yi?=
 =?us-ascii?Q?zWVVm5AqFYK3t1zD6pTFD/7RIhaUnTyLIq7gKbWWzTySP3V+rICn/+Xrcn1P?=
 =?us-ascii?Q?7m1sfnpUmH7pfTevG40OxKVkM0tUz287QZ//wcUwdKx3uw8deNtQjYaEJ5BM?=
 =?us-ascii?Q?Gbci8cblBXTchnAXYPzAT8d2rrqNga1F7T8oOaXb2pKEz0Nkv9URYysntAuW?=
 =?us-ascii?Q?zY4VZHdo6gvI8gWkQGg2qijM3XKawAJ0JU7NXMGbZFll1TxO1qTdtcFDGTf3?=
 =?us-ascii?Q?fvIqB5vmQqfaEgfbaNxT7QZgYlrPtOstOFTWCVF01f7opk0DlOCsdpYfsniv?=
 =?us-ascii?Q?7l05PvpSl9L3zzR2NA2NC9nWrG6HScX9/2Uo+KR3mn2L3LvvKx9N/kthSvHS?=
 =?us-ascii?Q?gcP21yFH3VaI2X/JBJX6qPd2DnHGemZ157ebtVvsyQR1yRxzNk4zfZ97lKn8?=
 =?us-ascii?Q?16Hr2yupz6vnbihFQaUh+uMnirz06V43NAmcV7jlZXGnlLQlq799rTDbF9jX?=
 =?us-ascii?Q?IP59vJExHYivDS9erImh4GDbQPeqyTJv9zIALKrFK6RbOFE5IDKKrL1alpQ8?=
 =?us-ascii?Q?gJ9A5AeNRiQTfNAdnliI4RiKXsfh2XfyDYfn5w6ggcwAhv77CjqU0cpvRC01?=
 =?us-ascii?Q?iPHuayzSjhsR1DFxif3bU5cTk2UVAsUyvWCDX9Rq7B6EjsYDxNPc+G92aPxO?=
 =?us-ascii?Q?lNUcGCgrpVinhrRzajHgCTBSlhDETy/3SVu5Tw+qaeM2VqCUsA2rZRnmf0br?=
 =?us-ascii?Q?htBJTfMxVCWXCVrMpYE8mP/akF6w8fy1n3qLIRY8A98OnPsf3yFN3Qw1Fhyx?=
 =?us-ascii?Q?VFNVo0ExKpwkauFIvbR3Qcz2Osar9K/UxZdJ1K0UUpkp4vwdau81?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff376f4-c4e3-42d7-4080-08df604cf5c9
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:36.9013
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ej8hEWgE9fDnCS1lWzYsqQ2ZLwOLtKpCDqAhHnTvzJYRwHxyesutJW+XdE284FwwADupNkrWQV7OlLKurJXzzZ74ERAWBI/X9s2wzP9Jg0qYhMPxP6QwzGD/8UgEr67+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:48 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25474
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
index eb390fbf5f22..44115da9e428 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -367,6 +367,34 @@ static inline unsigned int v4l2_format_block_height(co=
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
@@ -402,37 +430,19 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane=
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
@@ -456,22 +466,12 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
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

