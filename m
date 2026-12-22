Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.59])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.223.1797958797997243099
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=cu41ebZU;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.59, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jiotUNFkczGqteUxrFVh/7NVhvnNRPxe043p7Rebuv0XAWVztoQjvoAjPalRyroXlbxv+ItXyoKjDnNdWYZ8xLMYjFResboQ8GIaTyGytsS4ccav9clIKmXfDnla76m7JPUmHZAvnvAovMOhqOqWg71VcclgylMJdN44zdc+fq22L966iuxj49fP9Tz7APhMJWV2XG2vLO+HgxFRDr3TQP3ofGfFK/NgO3vox+dAmBUd6xs1uj6zw3Rynfe1Hv3X6ZdadK+dxfzsqkccxAlw0qE2b9n4wJr3bfM3QlFToeZX9aE+00KLC49zBOtthQrD1ogLBPq6NWZqsHf1W3i67Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=35075BWanNEYXBLoOqaQQsYRLEXkbe11LT0PeTZwJJ8=;
 b=f+poczRRasrvF4FSbE4nLtb139BwfQCD5mrkSqN1HUTPSAmtCpxVx4gW3IBygTyM9faO3dtlFYgtJs51zqrCgxH7vEh/bGPNvWlgTJoy3RQSMLH60GuXK7fr1pEQEuDrxTxIPrSYj1GIcGk6fSv4Lo9U40XJa89QItaNS2YtWlcoDqOv0BUkQgJLN2n5zjYU9Jhh6CNXlF7wQAuQj4fjHxQhz6cEwJHC3WHrb5ykBkDdOg9rc6GR836t5G7rb8KaO1UUDnOPYzOwEE+ND6yDIltT3Cvg6j2XuUmkF2P5SrEuKqNMG4rortvjPilxf1nC8xRc+FMM/Cxb18rZeEcu8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=35075BWanNEYXBLoOqaQQsYRLEXkbe11LT0PeTZwJJ8=;
 b=cu41ebZUvxgK2b9ZUrE2Ihz28UQUgrNsbaty1koSL05G0+9KwdgkH1B7vc/uROHCnVICt5xHqM193xMI+MQwMTIA+bNIndgyBi7KVPHhPelYw6wL6m0N2LfSSikCRvYgke0tFaacFDqzUXL0XCqVUNUfEnsVF07JSVmnHVowwrI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:56 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:55 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 7/8] media: rzg2l-cru: Use v4l2_fill_pixfmt_aligned() for stride alignment
Date: Tue, 22 Dec 2026 17:59:04 +0100
Message-ID: <20261222165905.2453505-8-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 1defc863-6977-43de-b480-08df604d0113
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261026140227099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 28rDyQd16bLLH1xMUMdoSMXJs+KQi7Mu4iVHRWnjV2Ye/hlthE/iCrAgqTdE8+WHIKBNJNgWB5fobtiDkCblKrFiT7DDSY3kjOperGyeD5q0QJVWB1GkPXbpRdCLbA93M0VIUai5UdcCTbJEFXf+MtfBnlOGWffZyDdYhON+Sldei7WUEvLKi2eQCNFQUro4LLJojd6WKsP1IFlASMKb1gBkYrvSWEP8CpQyQ66xcmfz3wX4HqARX+4efI9N7g8b1+okgEFF1r21sKNL0ABmTsKzb+NgCXkH8SGtajjfC9F3ijqHXDCSZXw+PmcczdjHqQ9wQPf9ktRCIoPj0t5dtaTVzrW9PcXByFPzDtLmu4h2ms09QoQgH9yDMdygmiGnoNxpyxGTIHut7BCNJn//gS0TNRlGPaHCcELL7bSqFeTwq0a2BH0QbvvlsY1QiUw6tIqOlS19/Q7PFYG/Q/Pnvi2e9kbO3DxqpnnULNo38el+NSALrKxfP7GULbBvJFxg/2YSgH9BeMWQ3D6KUW4qkThXD7moHGmfPh2kWYh773LuhtKJTzsQRqnWZl1jvQGNvAb9smQZKqQ1jebp58a2KEXkVQXFVb5AHO1RlhqIw2Jx4wRpFMl9z6nO9qo19TgyLnqDnIDjNWPXWu6tYxvseLW81KorG6Y4MtTk6bUFo3doD1uvANrZMtMYG1Od9IwHnNz6qfFSSQck/Lw1dJHpr09iyPJJCbPJuz3suiLfMHg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1C2UlLnN0qQbJ2jTZvMYbz7YjBOMWNpCKeWZG4zmcg1QDwiqevmXsXqQqE9h?=
 =?us-ascii?Q?u80Yf92SKGa8NXIWj7YEJOjDEUzDW4FwpxfGffOZ9EK3h/8//VWeYWghMC0c?=
 =?us-ascii?Q?M9GCUIfCCJNOr2KF7eHNXSXUh8zf5n4I5DtlHTBOutyzn1CA2FHPi3zfVebJ?=
 =?us-ascii?Q?qKWzGZ2pyHvGfhzok3IUdUM7y1UNDh4OkfNEvuu1GlXPas5yWMSPu441rJ1U?=
 =?us-ascii?Q?U3DUWsEVNKemzPomATLXJoiHfGMvRXTN/JC+MK40yzf86bkq3rkKNbkOG8Iy?=
 =?us-ascii?Q?y8O9CQOh0WAdZ8jr6m7TrnkWfeOMOD6uqoxnhnub8RWqJ/jPYq96jxXpTe6z?=
 =?us-ascii?Q?OEbuDZoEnsU/SHrSXq8nawZg8xatfJIr4VLbfnB1h8rm2RX9hlb5XmUQUmUM?=
 =?us-ascii?Q?81FGa581NKwG9qXSAbOQkVGtMPxGZVnUNJfWiOrJpGp0wqfAG0bHSPLKbhSZ?=
 =?us-ascii?Q?36yhWBj+trTd7qLvJ9i88TCCJijiLHa55iAlWTCk005pMSEHZ6lhVYyRo175?=
 =?us-ascii?Q?wJKlRvC+mc6KVZMun6fZGIDdxiaP7tcSQeQlrii7zJLxZJZyzNpoPjy9GfYz?=
 =?us-ascii?Q?/1PlbjVWDAEC2OvciBKUlPF48WhXWafQHcy6lxkBELF+1gSdM+C/0BKjW/V4?=
 =?us-ascii?Q?7aeP4IDjpDQ9xprIWupc7IcZl0qmb8k88O/KA4AHr4vPbrblfAYRNDk0RA4D?=
 =?us-ascii?Q?8snWcUenm9nS6gX9SQaMlybyoe/yDZjAun55D8EjxVLl+wbXSugDwXxiI8jQ?=
 =?us-ascii?Q?s7K+buR40jqBlJiiR4AjhbGF8cpbte4s1V9l7TnwSXHsviu2O5b/UuDIngGN?=
 =?us-ascii?Q?mEY9OfcIflmOJt0P40M54/GsKlZ+M4B3RnZk4YbH6LEF5/xoDpICnap7oh3k?=
 =?us-ascii?Q?c/AiFUn9GmbBESbqdK+ipXCAxWF8L6hP9Cup5P5OVhuLqhJXNu0dBsFcFrcf?=
 =?us-ascii?Q?lgRZ/4RQb5G7FLEHnQC17Gb0lahguJ8TjiMy8d36MW4+sZRrURbSwYEGyVzz?=
 =?us-ascii?Q?OD8WvTh7jQTCqePdOBpW/QUv/kkhn2Eef0upiXgzijTIc/VYWbbjCnuhd2c1?=
 =?us-ascii?Q?dbSBpRWHLkS+9sIHZsCg3fGYi41Q6oGBZ18WIVC0kw1Pb1zP6eb/3j3O8R88?=
 =?us-ascii?Q?YLYBo5rUFuVphOIFx9TsrWibVXBRZ5ZN6t9wUSB1kOfCot0iw+DU7wxLXovH?=
 =?us-ascii?Q?QsF4/35kGNkf37tdqdz2quPb4WuyAGdMVXTghF8wA4nvWMfASt1vYneZH2qL?=
 =?us-ascii?Q?nn03VryOidywUAE3dUc6GYaFrxH+FcpVmDK+gzmZXT7d5KTuw+92aI9PO3Si?=
 =?us-ascii?Q?LwbrDDEZbhnCVbvyH75W0ZKdVpLgKIwrk2DoMUbmMa1QXuMJmaNpAe4axFsW?=
 =?us-ascii?Q?OaRA7oiDV6H2RdERFsnGOzXDAPlTHkgYo3K3QFWWDVYCzaxyWamNCCBKVP8I?=
 =?us-ascii?Q?RBPaHdrykF7P7/mw48PI/OYVbNewbaRk9VRPZIn6W0ujT8khOtCxVtwXHkmc?=
 =?us-ascii?Q?xeZ0qa3amTe5A+SFwatKVizTSY6pOppnnMfeP4zrZgnelrLDu/QXw71e9Ti6?=
 =?us-ascii?Q?XAutnIbOfx5riC0tuYupu2eUvKAOti3Q+E/9wZzIKh8YqaZ2KklOswAlm7e4?=
 =?us-ascii?Q?YmoGDDspTdPQVsKQ1Z+DtgvUG/WfHbeL7HRJRGB4w/sQv5VUVVnKixxVlVyu?=
 =?us-ascii?Q?mEVskSz+mNmuIOEwbFQjBXuS+x5HutLpy/+sZAj7PpdStgOQeCuqUX2QLGhz?=
 =?us-ascii?Q?vc27/+EVj5LM1jD3Ny88DrHKj1ogQyO8RrNwWLUKKV0NVuERy1P+?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1defc863-6977-43de-b480-08df604d0113
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:55.8556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Dx+PwtbaQY7yjZJNB1OuKaJWIrl6IK+6V19rG893JSlUd/ViLr5dMWii0IgKW2PguuJOZ5fim5gr71dJc79HCxZPbPnLKrvp3BdKPi+vkibE/0L9CnxEwHEtZSxbKzv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:59 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25480
Content-Type: text/plain; charset="utf-8"

commit 4bcf5025452002ca0ac45dc6cbe8ec29ec0b66cc upstream.

Replace the open-coded bytesperline/sizeimage rounding with the newly
added v4l2_fill_pixfmt_aligned().

No functional change intended.

Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 4063e90343a3..5cf2fb5d9fa7 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -957,12 +957,8 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_de=
v *cru,
 	v4l_bound_align_image(&pix->width, 320, info->max_width, 1,
 			      &pix->height, 240, info->max_height, 2, 0);
=20
-	v4l2_fill_pixfmt(pix, pix->pixelformat, pix->width, pix->height);
-
-	if (info->has_stride) {
-		pix->bytesperline =3D ALIGN(pix->bytesperline, RZG2L_CRU_STRIDE_ALIGN);
-		pix->sizeimage =3D pix->bytesperline * pix->height;
-	}
+	v4l2_fill_pixfmt_aligned(pix, pix->pixelformat, pix->width, pix->height,
+				 info->has_stride ? RZG2L_CRU_STRIDE_ALIGN : 1);
=20
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
--=20
2.54.0

