Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=bZy4wcdo;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AzGAEismQL1Wg3f86K8JETt7h0MMVMpZjkxL/5/u1pwtn7n8rznrPKVLFssIXW5+fGO12xTB/+OZkn7h+p6DG+n1BA5EQE+KoL9Gwptczqo4055qQdDrEj06pMRJYzYfOpUCQTYmYkaS3niv3NF9j1xhCBeuueijDkIHNHpLGUFBRA2yLViUYjeb34b+5NxCmZLx0G/WwyZTmr53id1lfVgkL6qZE+53oKnjqEMcpYHw0VyPpgGZlgH3fSjG3aVH1kkrS6msu/Q8Au6QkDeuanYI1oWU0zat5KDQ680tBo0eSpZaXqsyjUgcpqlhpo0F76fY2DB/xZUN4hzZA6r13g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2jxkyEb6PWJIu5GAwmZQfZtgN0FTndxxvtmgj2PoiME=;
 b=tsIT7VToLpy8nA0SMlzY3VekSKKSZ3ZJGo+vIscAN6enqZhucwXYA7WQiCv4/w/TnoBek/VQP10WCgzsNkOjZH/VTr7Mclz70ZETsX3KJvyAf6JWLt2mtYMNXAVjk9MQa0Dd24q6fNyAuCFx4/Jg9vD+Skat4Ri08Vm2Lgy5V/bJe8I9hA3Ig2uPrK20FLYFEHM5/VDB1d6EEeXtWz0oMMoBgP/xsLry5ZOaj9sKpkjj2linoOVrP9dgwwSX+hcqUcV61CeUifBu1ip5EUht5y7xT4VnlLUPRY43sSYgXap4Te4ERkzVrnytIq8CCpCalfeQGKeFmFgmzE4GRPT+NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2jxkyEb6PWJIu5GAwmZQfZtgN0FTndxxvtmgj2PoiME=;
 b=bZy4wcdoMfOqh7uizdFtPdeN0MkY6W4/s7SuJ2W3IN03jcn6HCzOVcdVtJbrvTu6jSR7TNbfOCNX3Wr3aN64H9FOqF4DrDlEfA7mQxLMS+2o2R5rr+2CK+OrzpUsi0/2+hJoAF34dx3DiGwl0UgratO4B+tA+VilXgexsDSUAUTDh1uG/07ujCmkXn4gZCobvGY9VjUX+A/Ddc+/K/DZG3bCyMMu6/OQzZcBcKGCw8hKcBFcHoYBvJI1nQVZlj1clMpofPmpEiI6T267CPxkYkxYaadtxEfYE2HzyQVFAGbSyVAucKCdyX2rdQe6zyv4CP7Pd7OJK42GYDGRnkxxhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6619.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d3::5) with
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
Subject: [cip-dev][isar-cip-core][PATCH v2 03/10] ci: make the lavacli image tag configurable
Date: Tue,  1 Dec 2026 15:15:45 +0100
Message-ID: <20261201141553.379881-4-quirin.gylstorff@siemens.com>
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
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB9PR10MB6619:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b3df170-c036-4cc9-74bd-08df4fb5a0b3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|55112099003|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: DvDRAWjHnIocXAdeipMhk/8dLQH4DD3BJ7/WnIX371WBKSTVHwKFkbjU4HZeWwZuYq5De2zJE8qp1Xmo8k5dY9azdoxXsDRcTw5+cYMGyNbCB6wr0D8G1W2SW4pt+YmB+taxTfMDBxGvbVJJ+wbUuJZrVtskDjmmV6OxgECkPCaexB1hNvnugdH81bXzLXZXwfxeBrCdKu+llgrknTBZUoc4Rdl/FQVM5h/Z4+KaVIaiVlLTuLDV62yo6OdvIjR4ODu2lxwWFRiEBSqjy3igUaFYHx7KLTZxcJsgDnKxUVxdpTRDaw8yIgfJUheqs3JteEMnJj8FBaDaYKsdl/7htiNDQ6xC4gY8kZnN/nBO3Cu/gvx97j1yN7AQfKLW6446c7Rr2YdEqirwJ0nj8UslNi3cqWFayboo2TL89OTwn4L11zUPsmZbVyjLJlReJz/WlkqxsOfZmknCw4mU+l8hm/jxgZrC3/Y4pl77sDvD3fd+mEdld2kOdawxXes/u8gR3Dw5NBhF6LnS6cgk3UtbynHV/c7faP10P/kXUDidDtAss/N4wDedxaEGoxnWhmSuJmiO64KInmYutK9il9DdXsH+WWAs/z6B77MQ8/9+4Bp6ujs786hmdOzBKjAYDlHPy8UbsLdm43i2To/g9A9WahH7AbDCUvX7cu/dkKf4uO4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F0TflTOgafuza8bryUlLKCR4EeOi/pKFtGl+sL8y4t/efGmEwgmxqBwP4fRW?=
 =?us-ascii?Q?VF2Jq9hlcHVZFiiDe7vZnjxH4CWClGZ2Ck6xL85IE+l5LrS1hMZnNiB5erj+?=
 =?us-ascii?Q?t5VUOInmjS0icdswQzGR2+eBE4nU2Y8ag5pkatYI/1GApeWQ7XUh+SHQIoRc?=
 =?us-ascii?Q?SQqjZnN9c/i8XL6qij8aQMYMp6iOKYaRcluvgNLiys75BKAnAi9Ao8blMdNa?=
 =?us-ascii?Q?6hahLN3bm2xpeLuCBCYjco5F//dGE0lrK07K7hBBJKgT2ZAHCkFuZCEkhRzD?=
 =?us-ascii?Q?vXs7NxKEZ2ZRx5h+05K428w3BqzThpgy8KDgRWhyPPM7p5mvJILbyLIMRG8d?=
 =?us-ascii?Q?+FrUDjivWquZnQ0hxime++37jUopoZHTdpUSFSaLfhvikiestD7OugkOyqZz?=
 =?us-ascii?Q?6xjmhqm8uAJHy7vp40joPzFhIxRRToS2R91RGP8Lvya7rpk5DGDy1G4cbzif?=
 =?us-ascii?Q?zWSa4pkJ9FUdkBD9SXnI0sP5AV1vSMp9PJ8mTjJAS+7i4DvIvYPd4SYzOPgt?=
 =?us-ascii?Q?47XncvwhZVHHxAtsadMiAiqBYdo3VVFR1fGi02voJSb3U6U45fnOXNrYkHEy?=
 =?us-ascii?Q?dCYSA2R8QW+tXDjp3zoDrlQ6ttMW3OFXeMd11++/NomAzh3Kg4PGReTIHKq9?=
 =?us-ascii?Q?YdzsyQg4GWt5zvrn3jtiAo+Z9nnnSXbUHiEBLLldHF9hauGTcHj/Z8wAzglu?=
 =?us-ascii?Q?a49u2s5Z9LEJzw6ye+yLPITzOWOQ8BDNi6i44ILOL/ayY4zqREIHdpUVvHdZ?=
 =?us-ascii?Q?4n6YrOz3WRI6naTZ+33EjEEMojQr0JXidG/gytm/pRd3JxQGIpmCS2DmNLKI?=
 =?us-ascii?Q?OZmAbzjNyedBfzrG5CiZGQkHcKjqtqyi0cgFq23BciFgZ7N4biHjxPDCwPEd?=
 =?us-ascii?Q?3ezoy9e1HI3Yi/P4swKzfDLgNN5TTN/ROsJjvaXrLwdn5Q91ECzN6d5dprN/?=
 =?us-ascii?Q?pk65QuGH0nTR9OgCxIIaxC9zBpVWYbhWOX3MKUBja+9Lm1zh1L5kARFx6EiE?=
 =?us-ascii?Q?qHtGGo6L2iOAorvXsY19LY3xN+6tfLQWBrimTr0NNNnIifpQ9IU8WoFC0xGa?=
 =?us-ascii?Q?LonFR3q/KK+BmSEQBBtgQKDoQKD/N2NtLvIUsxltllZr1xvTWXpd2GaiHsTU?=
 =?us-ascii?Q?F7f85kWB3o8Z0FfWiYdIVJRccFbV7TOs8rzEiqEPXdHTuWYSc/ynIS+fLDiB?=
 =?us-ascii?Q?/uTDt2wNC4YK/og0n1Lg1UbnhqAAU81WnOdKsy3N98tEuqfXO/UAz8M/mpPB?=
 =?us-ascii?Q?b0jkkOiYjssYc5YR59QiLJDt2MC4B0b+dETmOJL2Q8hqEe1YIhk1jDX5Rf9A?=
 =?us-ascii?Q?nFiqhwFGH7dVp4e0w5janSfe/D+JqY4+vZmjxzK3GK8mgztNvzJq1oFbGWfO?=
 =?us-ascii?Q?XO9HWOnYnCcEYsSWCA2PoVkVXnXLn74Xun9f0wDEswAnWSII8KRb/phspfvV?=
 =?us-ascii?Q?pbhSmDzKvRKDftycIyl9muGv+K6Sr0vCe0ciDkIeVcy/wraZDu1hw2yEHs6j?=
 =?us-ascii?Q?aOQP+YCRm+7Hpbmyzb1sxdYIKzny/ywFOACyEBuQpyBS2vXZdEY/JBquBJxq?=
 =?us-ascii?Q?CfOXMVEuHSf0Y/RwtNkK5ShA6EW6tJouM3XXWUemGVGA/D464F+A7hW4nC2i?=
 =?us-ascii?Q?AK7tvBj1YNvohTcem4RUxcPPG6RJVDUyEAjaakIqgUB+cSSe1VCxjJkqid+8?=
 =?us-ascii?Q?xO17saBLyd7bZwHkO38Prj6BtHBS+uInfwUWx2KRzcV0IwjHQNjM+sAae6qK?=
 =?us-ascii?Q?S9SAFawvLly59GQPTFf16sz4jnGb6kw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b3df170-c036-4cc9-74bd-08df4fb5a0b3
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:01.4786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zieSByVl6nJkfmcNHL0PvZCIAV3y638yuIaTKr7JBR3b2SqhylVrzfV3EL5rwRd1ZVuhOAHHi0Bn0GOD+HOXLDKIbgK65MXV+iNQCcWlyTo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25259
Content-Type: text/plain; charset="utf-8"

Build and use the lavacli image under the tag LAVACLI_TAG (default
"latest"). A branch that changes the image can then publish and test it
under its own tag without replacing the image that the other branches
use.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index bb75e27a..de7acb78 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -27,6 +27,8 @@ variables:
   separate_home_partition: disable
   factory_reset: disable
   no_kernel: disable
+  # Tag of the lavacli container image used by the LAVA test jobs
+  LAVACLI_TAG: latest
=20
 stages:
   - build
@@ -472,7 +474,7 @@ build:qemu-arm-base-forky:
=20
 .test-cip-core:
   stage: test
-  image: $CI_REGISTRY_IMAGE/lavacli
+  image: $CI_REGISTRY_IMAGE/lavacli:$LAVACLI_TAG
   rules:
     - if: $CI_COMMIT_TAG
       when: never
@@ -960,7 +962,7 @@ lavacli-container:
   before_script:
     - echo $CI_REGISTRY_PASSWORD | buildah login -u $CI_REGISTRY_USER --pa=
ssword-stdin $CI_REGISTRY
   script:
-    - buildah build -f scripts/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/la=
vacli .
-    - buildah push $CI_REGISTRY_IMAGE/lavacli
+    - buildah build -f scripts/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/la=
vacli:$LAVACLI_TAG .
+    - buildah push $CI_REGISTRY_IMAGE/lavacli:$LAVACLI_TAG
   rules:
     - if: '$CI_PIPELINE_SOURCE =3D=3D "schedule" && $LAVACLI_CONTAINER'
--=20
2.56.0

