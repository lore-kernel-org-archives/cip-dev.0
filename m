Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75815.1797257588036549888
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:13:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=FDqyR5/h;
 spf=pass (domain: siemens.com, ip: 52.101.66.42, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fefpBYuhA7GGo/xb4qqLceFniQ1O9GTM1xHObCL8seO7nCqR77qS4pnMIFVHOJoBB+GLzPNnOpnp2jBMRLRSzkxx65RlVdKQ/wCgbtkL/2hFzd5bIfYZM9Hguia55zKirFdoF28H6eFkQkII/PEhke33H+GD+adtMyiIUBKbcjf7DohMV4nUjXw0zX5mJagPYs7xHh8oNHG015zAptoRmqphVrxvsDQCUouI6J1SN+hlxTlkCrprC8cc5T/Ts/Sri/4AqGAZvTFUxfGfREx6BAP5fk9UWZU4bVQWTsLAWkh/C0zK93e8k+kcwCYKs0R1LP+rSXtGa3jy4a1i65HGGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Knt+26pLF/LCq8km6O4j7L08zamvB6QcnKm3vDrX0iw=;
 b=VAIKvoXD25aWkDe7HSd26NzkiDiXamk4ricSMI1F8jdsyQXVWMCuKH9fdhX86GehvzNDoV7WiDeCb6rAmTOxV1eiuQHxQm0T2QY0D3DeRHYkjvBYsFVTBZoDES+pywywFiHFz7w9h3ZfVsQOtzgsizdUO2z7Fx1/9TJp0L/KN9AOArucS93O/Euilt7U8JrMV6N81z4XX6SYpAOJwHRRXlzgd/0YeVbyxaIgdHyvy+8MrXmnspBX6OdfOAn4U68qDIpEXrqG9rppViwKrr/QnT1UBY5S1jBDoTno/3/CjMHHkUNLSXn8cleBhjwA98ixfE+K1JjWp5r0isTXmSWIoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Knt+26pLF/LCq8km6O4j7L08zamvB6QcnKm3vDrX0iw=;
 b=FDqyR5/hx3MOA/nG8IKoOT//eQb0KFHPAzxfjV9wSRcSA/6daNA2AHqibdRG6ToIP5jrRYBAAeLz7HsU/p0oqYYf+2R9R5zp/VY4EYJeb5kbN8kxnks2aa0Gtvf0YCdq6nIGyMTG+8qKQNeVzY/CXFn02QrdCI7ZXx/aS1UeRZjeblwGO+JElMezl2XkDSZ9KQdDq2MJA12NnzX8aWaR7RB4cGIYWyPeVK0G0VDND2vBrQOt5gqWdzzW4pJasC4Lo6uvLU+NfcIFiRRA7DQ3sBUSBCAX9CwfL0ww+k1bDLswG5qxmRR+ExwOxw9qjh7M19OSquasdBe9PmEtuTGxMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by MI3PR10MB9869.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:04 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:12:59 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 2/9] ci: deploy zstd compressed wic images
Date: Mon, 14 Dec 2026 15:12:39 +0100
Message-ID: <20261214141246.1443907-3-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|MI3PR10MB9869:EE_
X-MS-PublicTrafficType: Email
client-request-id: 170a2b3a-3516-4d50-8c4a-8597e4a975cf
request-id: 71b51ac8-927f-4f7d-84b9-08df59ec5a0f
X-MS-Office365-Filtering-Correlation-Id: 71b51ac8-927f-4f7d-84b9-08df59ec5a0f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|55112099003|20052099010|10067099003|261026140227099003|261026130827099003|261026135527099003|261026121527099003|261102123227099003|261022115727099003|261021135927099003|261021133027099003|261022075727099003|261021121427099003|261021123027099003|261021130227099003|261022105027099003|261022113327099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 6/WnCbIa6P0tbmQzReenQ0SN58W9czPKniZpgw5zrL9YI6/yj732mBTEGsBJEIlmj1oN2Ms+6IsGJKLPzVSFBGYRLv+fOMgwfsj0PW4uQc6Jrgve/YT8nv0u0Q7hiwAt9IVigV5HOIQClYQoPbSknyoSgNDQQbS1kex7oyjpdOl48SoNxx/G+O06TgbZST4Az8a+w4ez2yarRnPGxiwXpnPTYPgsGurF8IoRziMeR13ZDJzG6La36mGqV1CQSQvXnEA+SwdfZscsBOn/s8HwWsEXOxriwEY4Kh3J0FGw1SNoc2d8JNNjKFfZ+VYJK2nBzQkxvbPYOfalpYpzMtJzPCUsj/YRCsO3IWG6Z2H6+WVK2jwoSMmm0zNjhDLLBG2lazj/zcdPoVfSVYcCHOXZqfSi7qdNBqtAHXs8nAk6lXcSfREFIb4JV1ORBPGdEO8XyibqNYP1hawTuxNJXL1seItXtIbViIC8nEKCaDd5YPCHqbIZLdhasswe9vxq6uV8N7kP93KElyX7jAc05JDtosPTHSFcEkigOJCmIPk6d/N4vw+8NlVbg1FSCHTu7L6n6SB8K61mEdIW8MA+X3ujk99ks91YlAvbxxm18jGb9RQgvj4wMGycvrExLQXsDKnGNwPErGFdCH4cH2zRiqKL8afbFcHqfgt0nVX86I1UjNw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(55112099003)(20052099010)(10067099003)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(261102123227099003)(261022115727099003)(261021135927099003)(261021133027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jUP1Xv8FFFXXordRKva/NE6pjryH02U+tp4goPJZ/sOFcxbHtkya48UtTCjP?=
 =?us-ascii?Q?H/Fpi0V++D3t/3+j7IsRCKP6xnVdyuO/5igxh8taAQgsjV4ccvPRcEHsU5Be?=
 =?us-ascii?Q?NSsFng/Ex8TuKJ80Kzz9/SumliUkxnwpuneXUvDudrC8bYSdp3nBpoU+nm0f?=
 =?us-ascii?Q?FL6i7C5YNl524EqJrAzd7/3gNgr6iyFQF4fiqMujLSkJtZ7uWpzfERFnX4JO?=
 =?us-ascii?Q?WcyRJMYgLwS12ht41c7FqsajFuUh4KgNBrXnAvzqM8VvpNvBvCQ11FInvgoc?=
 =?us-ascii?Q?35d31NNMrthOWAXUZ3/IAvb80NzussNVkr3ENu8lpRjiHOB5flMWc5FDrhZo?=
 =?us-ascii?Q?BqWW+fAAxnutfNMQc9ZEgOxepw8iXuL74ngxfxVp7C6NkaPzt6grfPsmUXGm?=
 =?us-ascii?Q?uR1ek1t6mUUM8CsOWh5wefrWpWCtWhqrcBrsp0H96o/MeoVf9nNY0E0I6zDD?=
 =?us-ascii?Q?Vl5Ewfl708Ci/kxkm4MEL2kCZ/ObmtK0S2jqv4UWZA39la9w0djUMA8T7d2j?=
 =?us-ascii?Q?fVKqL516t0/g3jBx/KxaJO57lakeS8oZxJbpMgCuu/g+IMpe+pL6DcsSqaZV?=
 =?us-ascii?Q?zpQf/d2l/XHZat9WhKcWSuF0vuvmTv4rUCa40bpcnGlvUFGU9eH7rkgikXdP?=
 =?us-ascii?Q?bmJGHgbEH+vgQ40eKjLwG+U4gZ7hZ/jgWxIeVD9NMiNKh6qcWSiGBqaliEll?=
 =?us-ascii?Q?YH2MymRhvvfp6FO9a1ZcxjBjc5Os8oIpvn040ozMYTHXRFSMuXBswQA56dwF?=
 =?us-ascii?Q?ejlZPTzj42uouHYhHxMyOtippGSPxMyiLK8Dbt2YhWYK4Bd/12mDMMtD/Y0U?=
 =?us-ascii?Q?SXwERu32t3ru46P18Fx0Pu1FKzTfD/veYgwuGxkjVBV2z5dCBTJIYhi3NX32?=
 =?us-ascii?Q?KujQEx3mehYlLGBs/ZfYVPOIc7M6PMkM06vWBTg9oROL1UFINyI0ihsyyIAn?=
 =?us-ascii?Q?NRnlx/yDfGRVzsF+8bf0N1mPkXjAHZq1VqKFKIfIOw0ZFIMfToqiX/3R/56Y?=
 =?us-ascii?Q?nAPmr8/5rTbx8xUikZ32WpZQqzfbqV2YhTHeTBHw0VRo6q7OPNgB1D2udz8j?=
 =?us-ascii?Q?QdT05C9dkPJQz08KOZP9QjQ62xz6QpfKUedbUgvSpm6KPUeTuYwyKVKne1fw?=
 =?us-ascii?Q?Uk0Zgb87qxvdq/tSG/Ik6x+eabloC7DQPo1C52m8JZO278v/6KusCGjk7Mmi?=
 =?us-ascii?Q?ILP7yFxJyqwUoq+7aa9hggNgk2IzXV4OQp8wRDsDJtlRiCNI0xRL29mh00+j?=
 =?us-ascii?Q?kYWnhxe82jPwBTD2kW3yq39oKVRDJocwDLhhZs5K3Bhvk1GwgfFnGYU2MtQv?=
 =?us-ascii?Q?LpfPIFaqz+G7U3D4xlnh/TRWccwUktlmV/jU70awQ+mbsYM/drnwAwDJut6g?=
 =?us-ascii?Q?5YTGP8I7gx/XKl8RuFOn7WkZtghRpsMtoh3/dbsJkpN3XHVaKAuudcB6QTs8?=
 =?us-ascii?Q?Pe0JtqqMnm3DB+VUyPa2EtX4+cQpnW+72UYA8Tn97y9dL15TbXQkn0WYb3vf?=
 =?us-ascii?Q?184QrWS7PE8UN3IFmD6BYdxCEa6Fege/fBRw+ozKalANS5nLE83gEFPGeSW2?=
 =?us-ascii?Q?6lnE9HPSC82s/J2pq3Tfgvwn43HViDOwj1+LsY5P2ZOTHb/V+EiNi6kGRfY9?=
 =?us-ascii?Q?IdqRjBkLkS66LzvLQ9Ae8a3BA5B67YDfD56sx6oOXLlorjfUsS5DB9UAVKEx?=
 =?us-ascii?Q?2izomaqUITE3JCV8TAVUlH7T5jq0n1kq/VjxTWylGBh1jTyL8AUBPsXYWnfu?=
 =?us-ascii?Q?dCpOVffcD0J253+Lt/huFfBClXt1XSM=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b51ac8-927f-4f7d-84b9-08df59ec5a0f
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:56.9887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +BEW9TcFj/9teLeV0Bz103GzKJKlwFtc3C94M1MOTNNRv5iYMB4gt8YJOp1Ivkn5cNnOrFxIQ9VP/WCJrv88xVVQMyXzejQWP+Zp6cKT4Pc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR10MB9869
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:13:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25377
Content-Type: text/plain; charset="utf-8"

deploy-cip-core.sh compressed the wic images with xz -9 after the build,
and every LAVA test run decompressed the image again, which is slow.

Compress the wic image with zstd in deploy-cip-core.sh instead of xz.
Decompression is about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz,
0.5 s with zstd). Switch the wic-partitions archive and the LAVA
templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
compression from the file extension, as it did for xz.

The reproducible build check downloads the deployed files, so it has to
change in the same commit. It decompresses the .wic.zst and the
partitions archive after the download and compares the images as before.

The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
and *.tar.zst.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .reproducible-check-ci.yml                   | 12 ++++++------
 scripts/deploy-cip-core.sh                   | 10 +++++-----
 scripts/submit_lava.sh                       |  2 +-
 tests/templates/IEC_template.yml             |  4 ++--
 tests/templates/M-COM-x86.yml                |  2 +-
 tests/templates/secureboot_negative_test.yml |  4 ++--
 tests/templates/secureboot_template.yml      |  4 ++--
 tests/templates/swupdate_negative_test.yml   |  4 ++--
 tests/templates/swupdate_template.yml        |  4 ++--
 9 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
index f8a79527..10452ccb 100644
--- a/.reproducible-check-ci.yml
+++ b/.reproducible-check-ci.yml
@@ -64,7 +64,7 @@
     extension: security
     image_base: "cip-core-image-cip-core"
   before_script:
-    - apt update && DEBIAN_FRONTEND=3Dnoninteractive apt install -y diffos=
cope wget
+    - apt update && DEBIAN_FRONTEND=3Dnoninteractive apt install -y diffos=
cope wget zstd
   script:
     - if [ "${extension}" =3D "security" ]; then
         image_base=3D"cip-core-image-security-cip-core";
@@ -76,12 +76,12 @@
         local base_url=3D"${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/${target}/r=
b/build${build_num}";
=20
         mkdir -p "$dir";
-        wget "${base_url}/${image_base}-${release}-${target}.wic.xz";
-        xz -d ${image_base}-${release}-${target}.wic.xz && mv ${image_base=
}-${release}-${target}.wic "$dir";
+        wget "${base_url}/${image_base}-${release}-${target}.wic.zst";
+        zstd -d --rm ${image_base}-${release}-${target}.wic.zst && mv ${im=
age_base}-${release}-${target}.wic "$dir";
=20
-        wget "${base_url}/${image_base}-${release}-${target}-wic-partition=
s.tar.xz";
-        tar -xJf ${image_base}-${release}-${target}-wic-partitions.tar.xz =
-C "$dir";
-        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.xz;
+        wget "${base_url}/${image_base}-${release}-${target}-wic-partition=
s.tar.zst";
+        tar -xf ${image_base}-${release}-${target}-wic-partitions.tar.zst =
-C "$dir";
+        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.zst;
=20
         if [ "${extension}" !=3D "none" ]; then
           wget "${base_url}/${image_base}-${release}-${target}.swu" && mv =
${image_base}-${release}-${target}.swu "$dir";
diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
index 0eeaba11..852958b4 100755
--- a/scripts/deploy-cip-core.sh
+++ b/scripts/deploy-cip-core.sh
@@ -61,14 +61,14 @@ if [ "$DEPLOY" =3D "swus" ]; then
 	fi
 elif [ "$DEPLOY" =3D "wic-partitions" ]; then
 	# deploy individual wic partitions, helpful for RB tests
-	command -v xz >/dev/null || { echo "xz missing" >&2; exit 1; }
+	command -v zstd >/dev/null || { echo "zstd missing" >&2; exit 1; }
 	cd build/tmp/deploy/images/"$TARGET"
 	if ! ls "${BASE_FILENAME}".wic.p* >/dev/null 2>&1; then
 		echo "no wic partitions found for ${BASE_FILENAME}" >&2
 		exit 1
 	fi
-	tar -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "${BASE_FILENAME}".wic.=
p*
-	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partition=
s.tar.xz" "${S3_TARGET}"
+	tar --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}=
".wic.p*
+	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partition=
s.tar.zst" "${S3_TARGET}"
 	cd -
 elif [ -f "${BASE_PATH}.wic" ]; then
 	# a wic image was built, so Isar must have produced the .wic.bmap
@@ -79,9 +79,9 @@ elif [ -f "${BASE_PATH}.wic" ]; then
 		fi
 	done
 	echo "Compressing $BASE_FILENAME.wic..."
-	xz -9 -k -T0 "${BASE_PATH}.wic"
+	zstd -k -T0 "${BASE_PATH}.wic"
 	echo "Uploading artifacts..."
-	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TAR=
GET}"
+	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TA=
RGET}"
 	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_T=
ARGET}"
=20
 	if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
index 11f3a5c7..d36aed2e 100755
--- a/scripts/submit_lava.sh
+++ b/scripts/submit_lava.sh
@@ -213,7 +213,7 @@ create_job_mcom () {
 	else
 		# swupdate -d option does not work on M-COM, so .swu file is deployed to=
 downloads
 		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_de=
ploy_download.yml"
-		sed -i -e "s@flasher@downloads@g" -e "s@wic.xz@swu@g" "${job_dir}/swupda=
te_deploy_download.yml"
+		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupd=
ate_deploy_download.yml"
 		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_di=
r}/${1}_${2}.yml"
=20
 		# Remove the deploy to download yml file once it is placed in the job de=
finition
diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_templat=
e.yml
index dd02bb75..bf7279e1 100644
--- a/tests/templates/IEC_template.yml
+++ b/tests/templates/IEC_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
index 107243d0..01adee94 100644
--- a/tests/templates/M-COM-x86.yml
+++ b/tests/templates/M-COM-x86.yml
@@ -31,7 +31,7 @@ actions:
     to: flasher
     images:
       image:
-        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-c=
ore-#distribution#-x86-uefi.wic.xz
+        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-c=
ore-#distribution#-x86-uefi.wic.zst
=20
 # BOOT BLOCK
 - boot:
diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates=
/secureboot_negative_test.yml
index a8e42268..0814b868 100644
--- a/tests/templates/secureboot_negative_test.yml
+++ b/tests/templates/secureboot_negative_test.yml
@@ -37,8 +37,8 @@ actions:
       minutes: 30
     images:
       system:
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
     postprocess:
       docker:
         image: debian:bookworm
diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secu=
reboot_template.yml
index 723adb34..2a150b8f 100644
--- a/tests/templates/secureboot_template.yml
+++ b/tests/templates/secureboot_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/s=
wupdate_negative_test.yml
index 70d4d770..950368f1 100644
--- a/tests/templates/swupdate_negative_test.yml
+++ b/tests/templates/swupdate_negative_test.yml
@@ -48,8 +48,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupda=
te_template.yml
index 63b3b10c..cd1c98cb 100644
--- a/tests/templates/swupdate_template.yml
+++ b/tests/templates/swupdate_template.yml
@@ -40,8 +40,8 @@ actions:
         image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
                     -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
                     -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.xz
-        compression: xz
+        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
+        compression: zstd
=20
       #Firmware#
         #Firmware_args#
--=20
2.56.0

