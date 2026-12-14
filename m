Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.20])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75870.1797257638718193747
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:13:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=cmTcB9Jg;
 spf=pass (domain: siemens.com, ip: 52.101.70.20, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IiyH6N0As0iKRhPyH4+yKTRFcJIPsfxQ0bvD4GreI6uSYlzPQFdgjH2GE/18WBhgE2ocbIjwMwyprQux0lkVYi95+kYZPHdxhhb5CYNYVTFnSTjhO4DXJoiEZuLhtDzVEua4jXqB+UOTh/JbUcc+dvqDm6Nm2L2cuwz6lOWuFpJhicopt4OItQ+CClpbH6Rlmd5n2EDYBEIDckcha5nN60g9kPxhH2LMOBxujejyLO4Ic9b7iy27E6HRy/7zNPIfjE3WszwBqDUR15uIF0hJ56XBv9HHCkjjjY3GXUoELQCwvxmJpB7bRsYRZysnv5PgNv6HhllOKXYKK/u/fh/ueA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gq9xCCFmqDYIstLIqczaYhKgnYPThPWTyu+syi1SZY0=;
 b=T8nSNTEHggAIyHlN70q64t16JWf++ecAyhTbhuSE8eof/H1z13nB4NVi7LNb0UdnDVuR2EQE54p1aHgcTTX+wxmupSrbPi5EMp9GZxCOLP7bQSUmkMWeMOI7j1bBVd5RMQ6oFbti7KuZMNaeJGYa2J2TL31YqWFjKpLgDCQ+32QuUsIcUg5J0KuHHwVdIoKSHHjt0WUXhfA2tCaIttZ7CiE0kuEG1O7LbUwCRtHEZ2oxGAHPVzPPCLB3KyANY+CnSbwmsg9G6VmcArYpzXPZplGXhdPa3T3WLBywfowY1wJCU80TvjWXd5XIcq8a+tPc5gGAKOZzkyLXKQ8PhXsHmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gq9xCCFmqDYIstLIqczaYhKgnYPThPWTyu+syi1SZY0=;
 b=cmTcB9Jggd0AaNt9d9QGg8QDVh24Zxp6JhHksVYxKcGYMC82uFTEz1jHBO4Yhpf5ASXjkIjQhdkWz51/oi3ZQkf2E5D1cKkfrpP2ocTPLCYZimHTIwYViUAjj5wHSA7p0oR7TgIDtIpSIOobrJ1KDdrbUL/tYNbUTmFp0NaZMBJFK96UKNfHg/CKPJJ6WnT5IFSEbvnp5y2DpZ2j8kn2aLRagMdSua+VCYxNRLBsJnxtDHvpfiRMYmlHq42i0+PVYzK0YY1rzoq6vE/l3l7vyFv3LEg6MeYrp3dP3ktqJG0utngnbvBCWQp0R4cUQHlZLYU47sNCiWAjMmfZy9otpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by AMBPR10MB9374.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:12:59 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:12:56 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 1/9] scripts/deploy-cip-core: fail on missing artifacts
Date: Mon, 14 Dec 2026 15:12:38 +0100
Message-ID: <20261214141246.1443907-2-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|AMBPR10MB9374:EE_
X-MS-PublicTrafficType: Email
client-request-id: f34abbfd-1934-4f1f-b03f-e409173e2d96
request-id: 40b04ddb-3e49-4149-b1df-08df59ec5954
X-MS-Office365-Filtering-Correlation-Id: 40b04ddb-3e49-4149-b1df-08df59ec5954
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|261009223027099003|55112099003|22082099003|18002099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261026140227099003|261022115727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: pILeQHg5z12UuKyRcfCO5z3wrgB2Mvyj36XqBEHZ3+Hs5UWzs+xypNhbjFt+IK45vkJTRoNS95Ps96tce+7CxMmWTatpzqtFYqJF9xez4xAFnvTkj8X+C3mxmes1VYbwq2p7saPQlteIfrF5F3oi2Q/vlxEjDLjTkx91aqsZjst8GyVzWjALrnfToO9OxOb4hgBXf2hXtLC6caYX48S/tgaxvJZ+8IBVayxruz/aaYS3wyNasD03eMHtE+Za4uFLmvX8atkvMu0OqNNR0k5AKOBbdydd7YqJBQAzq3gVTv7sf1ewPydgsWPb2WDVgGPX+jKcqYZ0P00yA621U0r60mMbSlIcOcfBhcv7ozgThpWJa/9nV+if0OQ1Yfr0kNUpm5DCz796ayg4AsEGwqXRIqjkrqzG8fDwVQzc0ZcKG+4A1q8yHR7b9o0Qm/6xgxdcGNnnMMwuMa7AZ/S+qhfA0sbDxRoTUm+Xg2K/WJYyEorLsR2tXJldzJ9qoXPGMh0sTbU5i+I2oROcwvL9GWEj1jedIJcjLkpm8QrMysrUmUNCQYvrz7KxI3PQOftJUjlyXHQoEsUlYvDZXqn3KslG+s5LnXbKLmmTtR+HrAjhRwD4K5sCobfKh9ui7tne8FThlchOXSihfa7h3epNaJP2NrAMNWX7kU5NSTj10HaBoaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(261009223027099003)(55112099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022115727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RH+oz8THGIABwER/1bTaHWw99FRCciN5g/g9MTNVRGNRWqMdmD/cP+WbCXpN?=
 =?us-ascii?Q?ZsdCJZWT2gXOfPHIqXBjzP2MrN6CS0T1nmpgsyjz0raWsLn8eyTOOE6QcHYk?=
 =?us-ascii?Q?9O1VpkUnxb6dSJ5fC4aHq4qKXaHDGCS61QUESaN5z6VTotzuDIyFC8aLA81i?=
 =?us-ascii?Q?uCrE/j3Fb9lkqPZAru0jbf7uyVOtAlgG7EGHZ+eBXAyxSJD7uPA8d57CaCJW?=
 =?us-ascii?Q?G7Uyu8nOc7bVWocN16h4jHorw/0Z/GXeGzORwedLa8UF/VQZxdaktOtn565j?=
 =?us-ascii?Q?QEhjc1E0nOkKS08URR1c304P8h4WOIle9j2HypqIIujCoBT3HYWOu1OJhwrJ?=
 =?us-ascii?Q?6BWC5F0hxr8YUAJpNjRv6bhtdUAqQrUa33RA5s1g8MIq01YLXcgMC/IqAt1A?=
 =?us-ascii?Q?M/KsX8Wj4yxk3d5Oiu7hLiLZ1pw2F0NydWbC9GBA0OUl7PTjmyE69sXc/FKr?=
 =?us-ascii?Q?wxLtrrg1lumGE2OeqxVtPXCj71JmbeqTKGHW0FdV4FTTyak7E6gjtOosxEBI?=
 =?us-ascii?Q?lz5+eqlXiPy+Pctc9ML0V+kJ+FKxpRIAWCGJhKAsRmqRmlDghULuoCaS6peW?=
 =?us-ascii?Q?VXuEXfjV+U34NQfiwJCYuFVrKtRPgFZIYdF5Lz2lyuGZGHZKSxiHMRJuNmxo?=
 =?us-ascii?Q?z3CDEkQD7ufOaBLka3RAHXJ0WtYUKno4OnQ6IMe0IyLWXTKUnCbbRiOpnHuB?=
 =?us-ascii?Q?ZXLblLkcqR+DC7zbm+uqEqUNdzIVgzcR9LtZtKNc2gW2pC9mCcbcVRH5oNPv?=
 =?us-ascii?Q?ZqnRRyQhHxrNehOsMCa2ThFwCSra8Q39BB7+lhsKRy29lh2ko7hwlFmuCWbV?=
 =?us-ascii?Q?hDcvg037tnbBLns004b6oHgnHeq+2xHDDKKW989oec9sBvulbdhAEDAbviWY?=
 =?us-ascii?Q?58b/c+jTUphGap+WRrewxIAVllBn5So4isnNG56Gm2dPrJLC+NddVGAyb8eO?=
 =?us-ascii?Q?BXuSGTmf+hWIwWO/ID4UBUA74O80flmCT8AJEAX+y7upX4fiC5MeaBEtKLPU?=
 =?us-ascii?Q?hq3RoAwfcatr6qhVJLZWwW31sZq3mpqrTG4ly/CLjt24ej2kcopsfDxvwzHL?=
 =?us-ascii?Q?J6mjY0YZkSOwoT+JInjB48a7kqVY0wOnnZCoaoygWYKBS5/mRHRkpvPTqARk?=
 =?us-ascii?Q?v/TNHFgCLGQB0cBBzQiu3jNMTNHX0972pJo7dcz7+MFRURq2sOxxDKwjtOux?=
 =?us-ascii?Q?SLXVw2j3KbXD5UhHYHlElmkrhypFmk31JGPANJnzpnq7iv/4vVZ091O8OG2w?=
 =?us-ascii?Q?I6XUcwb8VmZ5LDaa0u/RrRihGDOVZ8cYcE+VMnsFdCaT/l0fPTK0l1dlLuTh?=
 =?us-ascii?Q?/8cDzvrz4qFwbXk7OL2DHIaZcTiLrbgQdIlLD7sSLHvgLyRYrXP85nRMAls8?=
 =?us-ascii?Q?U15q5oAG3WnN98L6+mTXjbETkPfwGnLoFAWtHEOOHUOxfgutgbR9ja6UrNgR?=
 =?us-ascii?Q?DNfci4sfMCQBsJ9+bEWvSPH33lqX7rc+Z89xhj3fN8vbwMcKrWs8iq/XKsdw?=
 =?us-ascii?Q?ohw/8ebdln62/ltVK3p4hh0aS4vdO8JRA7glTYItfX48vcPNXcyCd10i+lXy?=
 =?us-ascii?Q?IJTeF13x9fdilEocGs1zLV1h2/V0dljupfQyNyDm7V0xah0WaQweds1h0rFX?=
 =?us-ascii?Q?IPwjE8H8qe+zbC+7z/IhcOTQNGbq5nNYowwgLrGLTZT7DmcmF7AJL5ABG8jv?=
 =?us-ascii?Q?JxmYmW3uVlqf61b9EuAWwBpNRQzOT+4PtSCU8C0BUfwsU2JjhLBCN+8rayN0?=
 =?us-ascii?Q?whOCuVI6loWPn6JJ2iAW3gV7oNXWpw4=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40b04ddb-3e49-4149-b1df-08df59ec5954
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:55.7644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V10/CtQi9/x0fPb0U8SSuPI6CiUShoNb1AGxrq/Q3EYETjEvEHRSmiRfQiTsIFw/Rx69FZxQuauxdc3vb+XBOVBuOBPLH8O9dzYTioUYRWE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9374
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:14:08 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25380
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
 scripts/deploy-cip-core.sh | 52 ++++++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
index fe3ffb77..0eeaba11 100755
--- a/scripts/deploy-cip-core.sh
+++ b/scripts/deploy-cip-core.sh
@@ -48,33 +48,53 @@ if [ "${NO_KERNEL}" =3D "enable" ]; then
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
-		tar --ignore-failed-read -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "=
${BASE_FILENAME}".wic.p*
-		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitio=
ns.tar.xz" "${S3_TARGET}"
-		cd -
 	else
-		echo "Compressing $BASE_FILENAME.wic..."
-		xz -9 -k -T0 "${BASE_PATH}.wic"
-		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TA=
RGET}"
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
+	command -v xz >/dev/null || { echo "xz missing" >&2; exit 1; }
+	cd build/tmp/deploy/images/"$TARGET"
+	if ! ls "${BASE_FILENAME}".wic.p* >/dev/null 2>&1; then
+		echo "no wic partitions found for ${BASE_FILENAME}" >&2
+		exit 1
+	fi
+	tar -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "${BASE_FILENAME}".wic.=
p*
+	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partition=
s.tar.xz" "${S3_TARGET}"
+	cd -
+elif [ -f "${BASE_PATH}.wic" ]; then
+	# a wic image was built, so Isar must have produced the .wic.bmap
+	for f in "${BASE_PATH}.wic" "${BASE_PATH}.wic.bmap"; do
+		if [ ! -f "$f" ]; then
+			echo "not found: $f" >&2
+			exit 1
 		fi
+	done
+	echo "Compressing $BASE_FILENAME.wic..."
+	xz -9 -k -T0 "${BASE_PATH}.wic"
+	echo "Uploading artifacts..."
+	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TAR=
GET}"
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

