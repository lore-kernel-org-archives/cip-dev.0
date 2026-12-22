Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.63])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.169.1797958703966766691
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=cnuMH2iw;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.63, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GlUY1T9vO5r9EfS/07h5RNdG7daXQF/mIuxXLlB9KW+MVAcJyOpJzhARCdaTI4EojouTv916KVIv4qiAUHynmxi7Gg1CINBTLsnwGKTwM5+aFTpA1s3lu0fkR49YG/aEaEIWvzk4HgnL5KM4KJKWX9RclLSYSDVHR2T3qQBWi9qnCno/gA3aeG5G66+1eaTiMjP6oA/UOVBmLA1N49nKSuMOZVGd3tbzt+Smcx/xiJUCvbLzINNG9btNcBc41nVkzLchjE5kLC6GYi1eIpqDl2zgIOjkadXeFDksGwB+ECy+cXKrPE00FFi5NJA/hE9jSaDyjmLn+0fF6whaiN7L1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FO+s+E43IKAKj+n6fIp/LBXHiLtp7fMjuHbfHiHNlKE=;
 b=QABkKnZxjW92fq483nUJx2LcotK3GGimyZdrKeAMHcYA2zHnzpCTB/oIphDZihHPrP/moT/g08D4LliAR3jgo2dwPS1BPUxsiw8RWE33JAhHX7Gm2SXLsi2u3HxRzAixVy4JyNNQOs0Z3pwaDylt2ldDrBB0l4el23GQBvWKdTNgzalS8yumbM86xBSBJMUg1X4CHogB6GFEFmxCiPiW4NrHJfJccj1/J9GEUVTgVDbLsbNt790rmzusKJLT6zh0FcFccK9OzDvdVTuT1MPYRMN26TI03iqaSVNe6717atJWIcZwV+hlp1Xp7PqeGUVNwE4udXv/ecGVN9beVYdhQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FO+s+E43IKAKj+n6fIp/LBXHiLtp7fMjuHbfHiHNlKE=;
 b=cnuMH2iwg4EHk9rMNfVSXd8aaxODwcKV8y5nFmRf/c5UdTD8qz6qCjhaPlS+wwiMWaoL/7AxA3ep1o7tPZCwH+ffz92qwHGMReYMNrKMJ3ozq8hOTipt17IrOWiTAL07bje7dr5T8o71yDfh1kRSqHmn+UWDwLQKQPuj5/A1CIM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:21 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:21 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 08/10] media: v4l2-common: Add kernel-doc for v4l2_fill_pixfmt_mp_aligned()
Date: Tue, 22 Dec 2026 17:57:28 +0100
Message-ID: <20261222165730.2453319-9-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: c6494bf0-ec93-44ef-7f0c-08df604cc905
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 4WesfjuwdhhD96vaxGbbKhqwJEPIEbk4ZPssAEOpP6AyKHmJnuqGxulafiHDDwj/pIiHAa46f4N1nrjVr2YZ8fgcWoArXwG3NEywplPdrMItTZjKVRYFUTTtyGml87oNKnyBMUqqmF1oYf8wG67172NYIOTpQRfeENt+ByzPI5lmtlfPrGc97ix5xdbC4cPvIAfj4ae9ZpNYUTQ88q7iJIlIImaIr4yJRYVb97R0DDRKIugI9IwvBvxfpho1hdgoEW/i8d5Jq8pJmFmdhehRr9CmD0koOMEvam0RPKax8xW13l1p9PlLTAClyOtIVUxhmm3aLgS0WX6P2O5hjYJ6pzj4ZiTjRbtZeH4W3lb94bgT8pEKsDr65RkPigv1KwiOzAc4XKmjT8JAIn2pFtEsmwbEJTuv7s2M1wiI/nX5wW3wxKboTY/M07y1QoZ+g4QdNjIyGO3NaeQsB9vOEhOmAZ0drW+mODl5CfuBUKlYaoVazUmv1GEINvTJj0uc0QoNHturQzi5VVBqDXUhLvgjWCsZUbViZB/jqN5JpltU3bD54QBCFlA7Q7YGeZ1uubgVDq7SXBBmYOPlWN0wwIaT4x4agtUzh6IdGdeH0XYRGLyQWx/5SO3FjzXyITGJXhNnM/808cKNVSZlZWl+n1fWJCFSfEX/4/3aUwC8j/iDvKVfdaoqnlAX4YbdrzJkg0ZESmZO+dt33CzwQ6q/BoZgH9lTor3T0mB/JQrA+qS7zzc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HSp9xbmxQslDHFDQ5XRki16lubLunDkF1ifvqUmj2AXwGNQ0td1GepYFOkey?=
 =?us-ascii?Q?hnLIz4DCeKxTcPF8LERFJOhPrFIgahvR2hQ9HGr+/+i9hEskyMl+ICjLT2bv?=
 =?us-ascii?Q?qzjZ8OctqSZXmcFV18ig9gpXUWIz3dI+u9qYAwqzlRmjBt/TTA8Yh13lPs6s?=
 =?us-ascii?Q?5oFYyxDWQ9gB1id41uX3g9Lz2YBXEaOWzNoXqbf2WCN5mZzECTRoEPQkIaW0?=
 =?us-ascii?Q?x+hAvT5c9i3eGqkWQGTRXRR3EVBPrtTYN9E6Z91els1faK3QZQ5zwFsbmeel?=
 =?us-ascii?Q?Sjb5Vhgbpiy/RlYL3sf6LHUHTUQaBghj+mirg6MrvgrSh3L4nbWuf75DbSFV?=
 =?us-ascii?Q?sML5KOR3X9s/sqwMdaUFLHE+MS6OjXJ7M+jOFK3fHvRkiz4D9NwdMlu+ZM4u?=
 =?us-ascii?Q?iqjbf/vbIiEljV9K3xO2iOnZkTSIlInDJZOSzk3GyUXlzwOjcxaPYsOTWhcH?=
 =?us-ascii?Q?2zGCEVUiygKc0cIuM6H8OLfL5Rm7EwTh7ja5ii8InrhiQmjo1lfvxFBoZ/JQ?=
 =?us-ascii?Q?pB05+E9DlN3yP/LlMCSLyU9SOfM0cPCKlSs0dWLLVtO0y4aF8rCCy7PKVrFR?=
 =?us-ascii?Q?ogyn8Z74po/GTdxIwKyl7IEGpmaWNZQdWX+X9ZtHMFCK3paHmqGbzHgVxp5q?=
 =?us-ascii?Q?Go3QjHyTBHplZl/uqbof6UM2GFsghS91p9D+zXrpzb2LfWTTQSoZGw0fbeLi?=
 =?us-ascii?Q?V4nJLB8+/a+g+9HHo/DCOWk0kiZG8PHPdBYklaGseZqfY3vVLoDwfC4Lqdm2?=
 =?us-ascii?Q?rF7Lnmt81Ac/ZTdTnW9mF+Ifsf5qKHLPlermWf2IKQwlMPF3qG6MoceikDPy?=
 =?us-ascii?Q?nifWs5baoBwhUVhcSgLbcew+GoyFJRtUpquYmdorqrFZBiIhzbDFxv56hmzN?=
 =?us-ascii?Q?y4sjTmrEHTyfh3rDnTe2KVFoX9zvYMv3Rn8/S/zzz/cdUwY2JWMeBRWcOhYQ?=
 =?us-ascii?Q?6sAMco6KZ1rGfUVQonoViC2hC61o9suz3ly+iY/sNR9C6lGKZQWLqFP90iUx?=
 =?us-ascii?Q?/Agr/4dAl+ivJn/GpKT/RH+06gDG3218bgDwM21sYsXe98ZpZGXuJLF6o6CY?=
 =?us-ascii?Q?Dfl3LQfPim/WAGzaikW75ZUHrilxNKpAIKXn1Fh3n2qRRjX9ihAsy9//jmCl?=
 =?us-ascii?Q?Lp9XAA9HjZSLzCFmgK4xcbY1ZAjbTGtr/dIyNThDMCXRbsxMO/hlyP5cN3Vm?=
 =?us-ascii?Q?RSfYPFv5V5p0jjzC8FEavLpt4mQDs1jGQREurmJZ7/tOcA/I/xUab9wiZo90?=
 =?us-ascii?Q?9EcWvv7+dF6LM3V/+4DgL4U97KyfEeKNYD29a8z2MWtvrk4wpKLLp/3hcd6+?=
 =?us-ascii?Q?ea7CMZbUauxQPrWQo/uExcHMMIHU5PdmMKLoX/fqBoUw7xNLm7UxL4UjC2n2?=
 =?us-ascii?Q?hrkea96hc11o5TTb4O/4l4ZfxFdwxQBeFyN4r0LEbH6GlUwSq4LIYWvUQVXn?=
 =?us-ascii?Q?pC/cnUFHR93unFCDRovwiQogD/Mnz6U/PDxDogCcmpMod8WNuHOa2iAcuUpb?=
 =?us-ascii?Q?BUKwC4aMmRErMk9DxEmx23Fw6SGJL2jdsldzb6B47ta0+/zxc3Dw5/zBn6r4?=
 =?us-ascii?Q?O3sEyseUHRGWfW8tJS2aHU/Bg7feSmVmfzYaUANC5KK/lQrvUUMFZpkfXmr1?=
 =?us-ascii?Q?UA84VNY+KxrJh2+0mE5z07w+aexeCWzy/hn+moTzi1xBRwtgBkuxy5/ZMPTe?=
 =?us-ascii?Q?qudF8fML6HIBtJXB0HT9RwkrWwdkQpezfN1LFl/fl+fdZNkohEbbsh1HZnvK?=
 =?us-ascii?Q?pOOKMMA6ciYdglyvWvLYT4ahr0wPkLdLPY2RCX8x0a1wFsgpaeae?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6494bf0-ec93-44ef-7f0c-08df604cc905
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:21.8907
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qO57+kV+70sclvFybtLh8pOMQ4r0s+yirAWv2KWWnGJ8ot8TifWWvZqWkP7iYiTdkc9cY1jYOqVGTn+w3KgbFg6smlH29Z1lufCfn5NSnxVxn7JtV3vcnrG1E0aUv3Vj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25470

commit ef3081d495ff9a05ce146fe9288d01fc5c0baad3 upstream.

Replace the bare placeholder comment with a full kernel-doc block
documenting all parameters, the function behaviour for both single
memory plane (mem_planes =3D=3D 1) and multiple memory plane (mem_planes > =
1)
formats, and the return value.

Reviewed-by: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 include/media/v4l2-common.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 54cf60cb0e41..457125f11f02 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -554,7 +554,33 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_for=
mat *pixfmt,
 	return v4l2_fill_pixfmt_aligned(pixfmt, pixelformat, width, height, 1);
 }
=20
-/* @stride_alignment is a power of 2 value in bytes */
+/**
+ * v4l2_fill_pixfmt_mp_aligned - Fill in a &struct v4l2_pix_format_mplane =
with
+ *	stride alignment requirements.
+ *
+ * @pixfmt: pointer to the &struct v4l2_pix_format_mplane to be filled
+ * @pixelformat: the V4L2 pixel format (V4L2_PIX_FMT_*)
+ * @width: image width in pixels
+ * @height: image height in pixels
+ * @stride_alignment: stride alignment in bytes; must be a power of 2
+ *
+ * Fills all fields of @pixfmt for the given pixel format, dimensions, and
+ * stride alignment.
+ *
+ * For formats stored in a single memory plane (mem_planes =3D=3D 1), the
+ * behaviour matches v4l2_fill_pixfmt_aligned(): plane_fmt[0].bytesperline
+ * is set to the primary plane stride. The strides of all components are
+ * aligned to the @stride_alignment. To keep the chroma strides consistent=
ly
+ * derivable from the luma stride, strides may be aligned to a multiple of
+ * the @stride_alignment instead. plane_fmt[0].sizeimage covers all
+ * component planes.
+ *
+ * For formats with multiple memory planes (mem_planes > 1), each plane's
+ * bytesperline is independently rounded up to @stride_alignment, and each
+ * plane's sizeimage is set to bytesperline multiplied by the plane height=
.
+ *
+ * Return: 0 on success, -EINVAL if @pixelformat is unknown.
+ */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
 				u8 stride_alignment);
--=20
2.54.0

