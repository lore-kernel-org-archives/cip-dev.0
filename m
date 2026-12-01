Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11956.1796134566564675947
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=BgIJNrsO;
 spf=pass (domain: siemens.com, ip: 52.101.72.12, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IWrG59z2RmsBF3SaNJIdu5fZcGFcImoUfGwdv2/jajkqeuOMk2IoRSJ39yqnl56zCqSjDWGTbv6ELvG4XtwNyehoTiJoiq14s0jTaWsIrVGXgQORMDxLPX6p/W1cZ5upGi6gU77w8XoPf/XActrt+ugx7HepxcZSFDPRzZcIMwr+QBIlDW9gnrTvWP40bZp1bwZMrkhk9DT8k3Pm6iIG1a68vRvuF52rMSvoKbzR1ipFbvmTKSGyic3wGAXeKegVXedZKjTL6RcDe6ZUIsWaGD5H1E6cEtX/CCv/Zs0fpsdasCBB7oG3NqFYmsvvJUiaPUUxNMVs/I2mPT2gR99hRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ICKDJ4g8akGl4ck0w31jSYYVDUfiphQy7D7Vi+rO2c=;
 b=mB71aMnKOJZaHfA9zzPlrYifjIz0/viv/hSP2TXr2/zku7iFYnWXcSZat5zy3XdfQuzR9xnOy4LAfQZ2iuyl/e+L+JbLqe64/WnFIJMIn0d/70ze4nZBNbXkbr1jAmhWO6FVYsAzzBG/MVYzJCTiyg5yT1i9AszXGlR6D0AwvPm5ABQXvwgQ+x+mRtBl+nSxjtfWosaN04qx90U6pL+6buMV0kYtryOBeCiBsYnz+BAtK2teAYUSS40LzwfyOxKoLBOdWgtjbsk+TjGYQfoi9u8qJy1TP3CmV8bZkJ18CJO+JV9SkS2ilgFDYVNglkhMkRPxQJetMaPasOk3XuCDNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ICKDJ4g8akGl4ck0w31jSYYVDUfiphQy7D7Vi+rO2c=;
 b=BgIJNrsO1Das4NJ4J/9WUGUdPjufdhFhfTGuyrLmsa8+VdHZNXUvkZr0TSkBM5FROXeeMFZzYvQoRwyI41Qip/o78/XQgNmcIZLrJVMfNl1ECMf+WWAG5GYbWpv1nLtTsA8dsrgdllwC4Ze6x0zcOoTy1YxySAUtMUMafRnMi4vwuf4sdhm1ChYPRzZsla9MF5o6l6NMhVIp6efvsp7Yjo0GkhsjJ0uk1ATo8xNCFGjQ78vo1hAVRk9agP5RKK6/q8UqYpte0DvZrxVIDQxFGAwF8L2LNdTisIbwnowU0X0JbsQ5QmHSJvrIZLJAXuvvEEUJAp1VCQ03MluKE1Ikjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS4PR10MB5272.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:16:02 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.008; Tue, 1 Dec 2026
 14:16:02 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v2 02/10] scripts/deploy-cip-core: fail on missing artifacts
Date: Tue,  1 Dec 2026 15:15:44 +0100
Message-ID: <20261201141553.379881-3-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS4PR10MB5272:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e2a0e05-a075-49c5-cc8b-08df4fb5a05c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|55112099003|261026121527099003|56012099006|10067099003|11063799006|261021123027099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|261028144727099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 6rgNlXQn7Psrs5TcEdELJMpjCbnwKVTPzJEEPcLJ9AKAKHOOHrcvHkiLZKM9lq2bgYfh9l6cy6hje3jxD4qBzXdoipryPSfvkljCJ3cAO5DD7k83TZqTRyvBfSqXQ20WyJI1cVx/QOBYldujiBcswckejfrgdC+mmdvN2DGXAykIO8aLpV4V/OUMZLDaUwTljV5hCcq51dQJxi6NmV/W6tRYDWTYaSEXGGpf7F5elzf7TYsG7WYzr9qn67L5zyNqxpQV5H+ps+m7tMUMtm+Awd3U/b1dFOj5FvvHnm5lhhNTZUV6FyUSswOGaeST2VOIdOB8aRJodSJ0AfDj6Mhlv0hJyvB6Nip/uVrKLU3SLJ25WyUyvLiOKcFZNfrYWOF9lQ4oO46KChfO+FoD9ruEEaY99Nqs/1jLpU0gWcnvmajKL6bMzxEzaiHdHSmv3SAmSdBy1bXFZARxvsiCTJT/v9ww4Zwlk0nEs8Cg8MtaOxui57J+SEkJtdXqdyC+tUyXBU23p/9dhDCgI4GedTx6lc+qbjkEsfXa4N8KNtFpMAVSfSafK5Q4v1dLIHMe00L6kOUtVFXX4yIHnatK7KzIyY1BUw1LvnUJtXAaoKNXcQsuVHU0owaRmErruclykRPywp9cZCfPi3ZOv0FrDkieQ458VgaRC3yBDzFNaDpktUM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(55112099003)(261026121527099003)(56012099006)(10067099003)(11063799006)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261021121427099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rSsIuhCHAEr4TA5Olg73wz914U3kF8fbykgY+MdGz5o5iwSF3z0VUuG+WHwq?=
 =?us-ascii?Q?if1AAr/Cjh9Tngg0/R+4WYAAA+WxmzSvBf4OFaakSIzlNSL59lxq4XE2mczG?=
 =?us-ascii?Q?izM/t076ws3FPJnYkAX2h69j9031LiPFqnUiAFyDfyVr4Zc1V5ajmbeF2Sqm?=
 =?us-ascii?Q?Rnh2hjMPacuNz4A4HhZ33fr/dEwaQrABCy7+XNQt6u25+cbRzSjQErl+aYuT?=
 =?us-ascii?Q?T/qvqz8cPUXXl/JvTZDQmq/n8CgIfuQiOSMFnkWinQ4rKBb5Qialk715irjq?=
 =?us-ascii?Q?7RYBprIzjtTPCE3vfzKGPRVCppZy3Q5M1lbOSmF6yrR/V9a7ZWm9xZ7ulFbA?=
 =?us-ascii?Q?WCBqsv5WJU7Mq/ZH5gnVCfOJwUXLzTl2zKZz3EIIthFWU8ZsLhmXeiFWHZk7?=
 =?us-ascii?Q?2dP0hrYtlWVazNmMB/N7yOb/JutdzeJWlO6CqkgqAkHsLFDDuNdetOUPZwqx?=
 =?us-ascii?Q?EmTe8suCX9yALLS46qVLziD88RALDzNdr7ZThiinStLp0P41uaDdQrZg1Xft?=
 =?us-ascii?Q?L4c7gjmqspcjUrkO0cgb3uFXf7nddDHlH26u1/B0pRxCfCQBVzIGCWjewy7V?=
 =?us-ascii?Q?ODFOq7v5QNTFT7nUflXa+r8odO5sQbRIzFPlOg1KAOjs3Zq+rPRg4gEA3BwY?=
 =?us-ascii?Q?PPV7VFBhmojEW01SHKPAusf1aV+fcps+SfsYC9zkGabXXGO5YUg2g+V8UUg3?=
 =?us-ascii?Q?2aN75wXktMVlcofimAk68/P22naHAQrcmeOz4Rw9KRb4fUYxFUzwR9QKxsUK?=
 =?us-ascii?Q?qunbKikIffWjpKE5DwJX2HzIgqmp3uUjBgaxsueQpPGb2rA7Zag02bw4Jq73?=
 =?us-ascii?Q?uIBDxVWkjLNx227deF5Rchz4MobDvvWfjw2dk2usPp1TWs6x2drpjELF3QFe?=
 =?us-ascii?Q?G9rx3hJjjpfWeNllt6ZsTQJLtZFNgc3eWsPDia9RDHoacIxDlB81N1Oa/iGs?=
 =?us-ascii?Q?/PSq8nNlSztOdyxiDDgjSa5vkrt3kX3euanlq+eXKeh/8n9yjEyQsgZnraJL?=
 =?us-ascii?Q?exKqK/fGVy0RpHGLVoXUe/JTu9VcAvFEDT4apSwT/hjxycSBvToty2zso/ZS?=
 =?us-ascii?Q?DJsUHZqdHlnu4wfnQp9grRJDm4jvzYiv2aFfa+ervVPR+EcQb4fjkWYipGGf?=
 =?us-ascii?Q?66CSwefrIhEAvrtF3sUp7Rq2qxiTqS/QmP81wv/m4z87B/s8IjT/B99EIfyB?=
 =?us-ascii?Q?sOQvQ2dy3gp1ZoMX1rcGhKgrVQYpL0/SWzQ2Ml4OwmAINJjBYkXOv7IF2cDX?=
 =?us-ascii?Q?6Mx6b6BPD0F4H6EEdmxlVl1ZGJJ9Og1ITuCpXXEnrMunzDTkFvZ2+u5sSTma?=
 =?us-ascii?Q?TViVwHLWqOcQinRD4m36pAmIdn7PjDqNRD78/zm1KBQtKbLXys3K2A6YHnAF?=
 =?us-ascii?Q?zljgrsAoyYK8X/3aQ30xPGLyBDP405gVdEauifNrlNKvbg/fXS3fTF5YtKtA?=
 =?us-ascii?Q?UYBxkYWoI4SYgddHNr4xZoP0NfwKATR+qXVZLAcRqS9ODUT/hQsUopd+f26+?=
 =?us-ascii?Q?592Kl/NiqipWSWR9PBml4aI1MyYww2oAj2noe4RfVH3JP4abMFACvQCwV7Nb?=
 =?us-ascii?Q?p64Zds9DZhOvlu/bTDiy40fCLJ14Mw+0VNShLUeAzxazzXme5VS/jHdoUSvx?=
 =?us-ascii?Q?AiF2OmRKPEpr940svVo60lhI2h1xrJDQUFHVVTHNxMJ84nCSe2av96iZbFPA?=
 =?us-ascii?Q?flW1VUvYtH9eHlEbQlqA0OQx0qdEYID6KvyzBk1bYnU1SlX9m37MEmYCTOmV?=
 =?us-ascii?Q?TwdiZ4L9YBiHs//lWLEEipCpyy4xgB0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e2a0e05-a075-49c5-cc8b-08df4fb5a05c
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:00.9134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h9laEGC3+604u32qOI4eXuxMcZds9eR1EZmLtHLWIKGKpEoUY7ygqhTOyhTEjVILGb2Ut0ZlMmXg/nt56J9Eu8pyTO5D+gFbl7TdTeiwL/E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5272
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25256
Content-Type: text/plain; charset="utf-8"

deploy-cip-core.sh skipped the upload silently if an expected artifact
was missing, so the CI job passed and the LAVA tests or the
reproducible build check failed later with a download error.

Fail the deploy instead:
- swus: if the .swu is missing. It is only deployed by the jobs that
  build update images. A .wic is no longer required for it.
- wic-partitions: if zstd or the partitions are missing. With this
  check, tar no longer needs --ignore-failed-read.
- wic: if a wic image was built, but its .wic.zst or .wic.bmap is
  missing. Both are checked before the first upload.
- no-kernel builds without a wic image: if the tarball is missing, as
  it is the only image.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/deploy-cip-core.sh | 50 ++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
index dc3a222b..bbafcfdb 100755
--- a/scripts/deploy-cip-core.sh
+++ b/scripts/deploy-cip-core.sh
@@ -48,32 +48,52 @@ if [ "${NO_KERNEL}" =3D "enable" ]; then
 	BASE_PATH=3D"${BASE_PATH}-nokernel"
 fi
=20
-if [ -f "${BASE_PATH}.wic" ]; then
-	echo "Uploading artifacts..."
-	if [ "$DEPLOY" =3D "swus" ]; then
+if [ "$DEPLOY" =3D "swus" ]; then
+	if [ -f "${BASE_PATH}.swu" ]; then
+		echo "Uploading artifacts..."
 		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.swu" "${S3_TARGE=
T}"
 		if [ -f "${BASE_PATH}-broken.swu" ]; then
 			aws s3 cp --no-progress --acl public-read "${BASE_PATH}-broken.swu" "${=
S3_TARGET}"
 		fi
-	elif [ "$DEPLOY" =3D "wic-partitions" ]; then
-		# deploy individual wic partitions, helpful for RB tests
-		cd build/tmp/deploy/images/"$TARGET"
-		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.=
zst" "${BASE_FILENAME}".wic.p*
-		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitio=
ns.tar.zst" "${S3_TARGET}"
-		cd -
 	else
-		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
-		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_T=
ARGET}"
-		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_=
TARGET}"
-
-		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
-			aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TAR=
GET/firmware.bin" "${S3_TARGET}"
+		echo "swu not found: ${BASE_PATH}.swu" >&2
+		exit 1
+	fi
+elif [ "$DEPLOY" =3D "wic-partitions" ]; then
+	# deploy individual wic partitions, helpful for RB tests
+	command -v zstd >/dev/null || { echo "zstd missing" >&2; exit 1; }
+	cd build/tmp/deploy/images/"$TARGET"
+	if ! ls "${BASE_FILENAME}".wic.p* >/dev/null 2>&1; then
+		echo "no wic partitions found for ${BASE_FILENAME}" >&2
+		exit 1
+	fi
+	tar --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}=
".wic.p*
+	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partition=
s.tar.zst" "${S3_TARGET}"
+	cd -
+elif [ -f "${BASE_PATH}.wic.zst" ] || [ -f "${BASE_PATH}.wic" ]; then
+	# a wic image was built, so kas/opt/deploy-zstd.yml must have produced
+	# the .wic.zst and Isar the .wic.bmap
+	for f in "${BASE_PATH}.wic.zst" "${BASE_PATH}.wic.bmap"; do
+		if [ ! -f "$f" ]; then
+			echo "not found: $f" >&2
+			exit 1
 		fi
+	done
+	echo "Uploading artifacts..."
+	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TA=
RGET}"
+	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_T=
ARGET}"
+
+	if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
+		aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TARG=
ET/firmware.bin" "${S3_TARGET}"
 	fi
 else
 	if [ -f "${BASE_PATH}.tar.gz" ]; then
 		echo "Uploading artifacts..."
 		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.tar.gz" "${S3_TA=
RGET}"
+	elif [ "${NO_KERNEL}" =3D "enable" ]; then
+		# without wic and kernel, the tarball is the only image
+		echo "not found: ${BASE_PATH}.tar.gz" >&2
+		exit 1
 	fi
=20
 	if [ "${NO_KERNEL}" =3D "enable" ]; then
--=20
2.56.0

