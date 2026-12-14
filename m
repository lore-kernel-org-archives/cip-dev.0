Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75819.1797257594861070355
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:13:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=i3XVXhEF;
 spf=pass (domain: siemens.com, ip: 52.101.83.30, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vg5c0QaoOsoMuc4rqgkdqn3YVWjPsdLiJo/Xj7rzLIZmCkDqfsMz2b6CAcUxCUlgdA7ObyOjfJhvJJNqNzYV2+J7rf5PrOcimLK6/cetjy19e/3PIm3TP/XMqUJwzOlMtQvsNbmxS4I8uyYbaifpYshi3LsbcF8gXOt5Feizdeza5vaciyDt7//+/+Q4QGpTi0oMi8IdQ55/HPID/RM8ZQASb7QrSnBcUG7nH0ZM31CR5Ez/wMs6PLipnfqguCqO9rTCW6hbW8/vXLsw8jn85OFjV/5yE+5m0u/pjVSywlhy2591FH1mN4xtegKdrncroYKj/xJmh5zFM8e3Oj3QCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uK4o8h0mTLSDNe6nOxin3A2iRtQQnGwZatzFHcLqUac=;
 b=CxaS6aPMnBN89SW8q68RewQvD34qPyN4WGZjryTgW6z0xEZmSjsD2yqNXkqTnqbRdNjmkoWBkhQ1HQx9EJgQqP1F2HMdsY4/hd6g3jy/r75EpjB2ExEaKWV1XmXSAIYuZwLfo0fsAlNk/2nphXYWy8vwdJzEoHwGcQRDo6p9TYaapV9El8lZQ/AlPeY9msTF/IRIN3wNpf9eQhiVNkRgHzGQvSHyd/Vqc4Ry+kF+VJ5oHaRAZjTKiHqdAIKR5NnF58zxXCzHNI6Xzff03/lSWskJ8KcIraR/BMaRW0QyWmZ1510bl0zqTdlPDUHmgqKglHuZg+bhmpIWwvcDXnm50Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uK4o8h0mTLSDNe6nOxin3A2iRtQQnGwZatzFHcLqUac=;
 b=i3XVXhEFOQlmSl44Wz0iXudgDvV7OF22VXxLyc9+nhQsXQAcCCIGvoqM63fWiwTDG4LKkKhMH3RY8gDVe5hC9L9eNcjkfDZN76pMPM09QrGPpglImHRyWqCRblO/UQMAr8/mvaoSVmGB2pF+qLuUtxb8ZXOvoHM0OlZqTixDupoPOJO33GKfUD1xFbM8nLYO7QrvXeOY2KSqsJd2XGzaJeTad4ipDpUtsV80LTWe28toW74CHkNNzw/Exvh7s3PdWLgeLpL5v6s1Bb3V82O8hpWU53r2ZTq9m6/EyP4hHItnQ7mfa1VPb5ZTJkYIp6DRNQGD4hxJ7cGINEtYMIM1jg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by AS8PR10MB7524.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:08 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:13:04 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 3/9] ci: make the lavacli image configurable
Date: Mon, 14 Dec 2026 15:12:40 +0100
Message-ID: <20261214141246.1443907-4-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|AS8PR10MB7524:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8ab2f971-ae97-4e1f-8816-a4e28ecd246b
request-id: 440b6f8d-d4c0-453e-4a97-08df59ec5a7c
X-MS-Office365-Filtering-Correlation-Id: 440b6f8d-d4c0-453e-4a97-08df59ec5a7c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|55112099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|261022115727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: +qIWdRn0qxi4lpDOB60YrIsHJtahycXD8+pGYzirSnEdt6MYTZa5qwA+CeGLZhoZuMkK0rzEDWwtzB2s6SSeSk9vjfuL80udDWpPhJ8sIDmM1ORZ9iy/C5ZX+N7h5QwYI8k3jKAIje+eQynNdqUqg8qzo4xSmA7vvCvKGbYDs/yVY88WhSvDZJ7SvVkBd7XEizJZ7A+/x5s8dNpPrth4St597yDhj3Kp76rFlaEL9hx/W4HnImGXUlA0KLOZue4P3oIn+OqKeSxfWWZfCvCEiKmExbbpyGtrbdfhAmuZCREbhPBDiFFlEZBp2cRYI7lx4mFbTfq56w8sQu+k27CdYVZluaS1tX9DOv2poeHCIG3lhO8q1QQ4Nb6/XNYjQU8Trp5ct/FcCtvfzxQMAFJJfFhK0YGSktDxg2y6svd/+OJ0QSsyo7AP/k3OGCESBI9b/gUGuSLjVUYxx+YtClqMeqjOUK8BS+W6EvF6MEQzBjfzaGhyEe0DShQKolLhjHz6Dq2q+axSRyBeVHjInngdkR7tQjrbVU0C5HTRaNAJxqkmTehQyk72vpByTnA/lZyQJQs7/WKtYbD8p0G26NZ3HtIV1tJSgrIUTfJ2p9GrzqQ3xpXYU9CmUZhAmCR5KW2GVGHmY1HLnWZuPMjVDj7iDycqfHxiNSrkGWPdwAAeGuM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(55112099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022115727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BJ14KTYxEn9poNO6NY9gYNMZmHW6FfleOujrK49tQeWAp8GgbzQIbEnnbeiB?=
 =?us-ascii?Q?uycmeaP2WK9olpedZKEoVruHXlusadN+fP5DBvL5lf63nw0qR3nUtLxPrJFg?=
 =?us-ascii?Q?kKtImYfmHhG6jQ8d22GRUHFJ9frlF1O1ApIEJPChY8KquHjZ3XGYJ/v5Y9kz?=
 =?us-ascii?Q?MNJV3u7ZtPvHGeBTy2eT2r1jIQrhkKtUdwpr8+ES0TBS9Hj8rGUFBbXKshOF?=
 =?us-ascii?Q?NS3otrGh5VYvUvLEQDJysJStyV+bnZ5p7UnZivJwHTOQ2alR2UXbSYRwZu/x?=
 =?us-ascii?Q?3T5orGIExecXAno/D8tIc7KHASMem11laBiEYFtUHtSbPVAmkIV+/LGKkHqc?=
 =?us-ascii?Q?76GNK0xzAVOgFPUxp6kWEIB8M/bQqKq7Uw5M7+/tGIhSsKkx0WvhMxqjKKg1?=
 =?us-ascii?Q?+safp4YgHmvHlLK6Y6RHBk9ejPLrped6UE293XiAH2li7nLSzb782jOtxAl6?=
 =?us-ascii?Q?ztWQWsUac15YwuBSCn78CIwqOvtt5tOdbJ+duwz9PncyAffbbArEqn7V6N0H?=
 =?us-ascii?Q?lJ1srziDhQAQRx+3/DKdJqzwooQk0GgXG/2wvLbjR7SXpli40XQpyyND9Ls/?=
 =?us-ascii?Q?U1sUR9tZx/ftK561b9OQ3nCnux+E1EDCxqnXjaRYv+owaT0QcxTOr/PVlo7X?=
 =?us-ascii?Q?S3aXGz/7MHRrImfCvtvhmU2nPmJBllNt5wveOJDh1d/fMBm62J/EN19qfWau?=
 =?us-ascii?Q?B8i0pzOIyWSM4BjLC7wrbggEJ35eXKXwGelt20eDntyHW67czSCIkUFIbQJX?=
 =?us-ascii?Q?jdIr1ubWbKhISeIddIHYMZtk4tC6TF0raJJrgDP8yZ8kRf51bRKEYwBc1VAT?=
 =?us-ascii?Q?2oJkdHVr1gtt6zozhDWRjF+ydEx3tsTcGYItaIsAjT13JpOWr6/yKkyPqWst?=
 =?us-ascii?Q?oe2T/dLfsn0JnilzYFaBUG2c5xS6S2c2DDqTqqIBH2yauNYoQcdCMMnAtZFT?=
 =?us-ascii?Q?Io/d8+qjEEgSe+9fZ39O6qGf2NOivlmWvoQOnJtGnc1R7MPiOdIeGTH8z0wx?=
 =?us-ascii?Q?Pl8w4LH5XoNxQv3+smZ+PgsdaJZ/W4qcYPGLxR9cb2H6RE21mKIEVEXU6vKF?=
 =?us-ascii?Q?SrfMWvWxMMl19Iy+qPkm5y4bZ9C6moZt383T7lAHyOrbz0vvGNE1wYqB903c?=
 =?us-ascii?Q?+KcQojtZ3a3H+Gx6w1IS8zi7NKHYJW3vhvnH4CjTN7wq68pYp3rBPwdBOyZ7?=
 =?us-ascii?Q?CukBq+bWF0+6i+3Ialxp/ul2ltMMD/3OdX0vA4sTzvpwGca2YuzHXejMb8su?=
 =?us-ascii?Q?h9GDF1dqX06NwPniGt7mEwBNmsvoWn6K63ytzc9i+q053kgQAU8I/79X96a7?=
 =?us-ascii?Q?75n40lkrvBEA+s9KhLA74JwGQH+fhvHgUk+R1BzzqJSol1XfwNkewSkwv3Wh?=
 =?us-ascii?Q?HJqFAzg5ielgIjKP685FahFUor+SQRbMd4+UaK5RQ5ieAOCFm6uVu/RfofWL?=
 =?us-ascii?Q?5sJ0/y82Z5haxTWxRdDWQN31SkuSp9kdv07fwXBC4Ui5RkGDOakPMaNUquvk?=
 =?us-ascii?Q?nxi+eSZ6E8r23qtaPHdzmfTpfXnUGKkNI4NwkQd44MyoftZBodJstb499EuT?=
 =?us-ascii?Q?7fJ9EMaBGRObI9nNrKZQ9RQgwZXUwIwweShpbUXivOYOe07qEtm4Yd/guTdC?=
 =?us-ascii?Q?BCZMz0bswVYYRwqYfzlXsIh86rpXC+HP7CHhLiWk2nbOiDveX5DAdPE7KDo/?=
 =?us-ascii?Q?QhVI9cBfOksV7NVhFDCfz62S2RFg5tym6YK48YhUIcWuFlitBZSFYS3aqJz0?=
 =?us-ascii?Q?PGOWl10EfoSqqYSZszZQl+DaDPkxXtA=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 440b6f8d-d4c0-453e-4a97-08df59ec5a7c
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:58.0608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LqszOCXtnuRT4n3AyWTCiPwva8AWiwIrYEMyCxwwE/CLwS52ZrudLK3FidvRPw5x78NL8rk1gRS7KgFQLXVUajvqAEaj8iGUx3+G03gs4gM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7524
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:13:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25378
Content-Type: text/plain; charset="utf-8"

Build and use the lavacli image under LAVACLI_IMAGE:LAVACLI_TAG. They
default to $CI_REGISTRY_IMAGE/lavacli and "latest". A branch that
changes the image can then publish and test it under its own path or
tag without replacing the image that the other branches use.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index bf21e744..b560fc85 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -27,6 +27,11 @@ variables:
   separate_home_partition: disable
   factory_reset: disable
   no_kernel: disable
+  # Repository and tag of the lavacli container image used by the LAVA tes=
t
+  # jobs. Override them to build, push and test an image independently of
+  # mainline.
+  LAVACLI_IMAGE: $CI_REGISTRY_IMAGE/lavacli
+  LAVACLI_TAG: latest
=20
 stages:
   - build
@@ -469,7 +474,7 @@ build:qemu-arm-base-forky:
=20
 .test-cip-core:
   stage: test
-  image: $CI_REGISTRY_IMAGE/lavacli
+  image: $LAVACLI_IMAGE:$LAVACLI_TAG
   rules:
     - if: $CI_COMMIT_TAG
       when: never
@@ -957,7 +962,7 @@ lavacli-container:
   before_script:
     - echo $CI_REGISTRY_PASSWORD | buildah login -u $CI_REGISTRY_USER --pa=
ssword-stdin $CI_REGISTRY
   script:
-    - buildah build -f scripts/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/la=
vacli .
-    - buildah push $CI_REGISTRY_IMAGE/lavacli
+    - buildah build -f scripts/Dockerfile.lavacli -t $LAVACLI_IMAGE:$LAVAC=
LI_TAG .
+    - buildah push $LAVACLI_IMAGE:$LAVACLI_TAG
   rules:
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $LAVACLI_CONTAINER'
--=20
2.56.0

