Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52376.1797867282957943650
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=q9bocL2K;
 spf=pass (domain: siemens.com, ip: 52.101.69.43, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ScLBgKY/TuHgJ+AGHUP0qM/njwPqlITr1tU+E18cWUKBsAbpXr8ZTAuLnL/vTMQJp7CQsqAv7qAp/RAhZYPtV5+2Avqdf+rgJN3+LDswh/oNuIt2ZvDWUeEbNbQBXvUV22u6Uh6UTEWunPzOZ1Vrr9lf6LyvuzWv2WM9gzyPkPEtx2MAVrXhlYnS4uTnAg+tDmvmaeCFJ4g97hATlP5U5E3SEVYSkCkYw9l8mqpxX9/UXSPI/YiijDeuYhsChoii828rzZHcyI6mWuBhQ4RKMurlEqS/EF/qMLPCZm0WJR6hJLuZK5LTXqls0AJBc3MOUS3fn2BjzArn7QVC5DLAMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eN4JJplI1IO5S0awmJXONQKnlRODKdXoz1r7F8+wMow=;
 b=t2hVxsNIeJM28DPJ/mt3VEn93C1wU8JCfmBkChQiVLt4MqfYM5sI3rdodr6remJayZzJld+UC2BsM8Njul0xf7tRg8cNoMW6Mq8AoRNDnBE9WsRrahXxs8gYAhN/fYCZS5ud/Jee05buVFxOQrmujFTTFd1t2m2PVgo/uO3NmPoSYGj0JlXbpYDxaUqK55h0KVJlXmsADeR1mTsRQJ3oN6J/cKRelK7UhHmbodsrul2P03Cu4Pc+eK/PfpKGVKgZIDcqkbHD21qlO3wx/qtNsWgEH1lPvBOOv9HEpKLefP7ILo0OcxtC8InB9lHPIfaXSmd2CTjx9RG6y9toMBSUsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eN4JJplI1IO5S0awmJXONQKnlRODKdXoz1r7F8+wMow=;
 b=q9bocL2K7bmTR73xWfkLxy2daFTcjFG0PB4qiySoPzBQKg5wXqVxBwvKUEJu9Qiyzwfhy0CLwQymmSZC+j2/2OOxw8J9HfJWeWuRsYrTf8N/v9tG74shJPZTpG6bKrfS+fmboVvEU5V41GWbDHe/V2VOGR3F6bPxyVdW+82XtvMg382urjrGQOd19PZRR6xc+9/go9r03A+ih8K1SbX3qQIA1JT3yXoHKNn4x3Nwtd4M0pWk7BWWoeY9caRqgo9fUncJXgX/7VGgR4RBebhEYKyOII5VWnkVHhhXwlDTy6kvYZ0H/MvKXtbF9g3JQbIghzY5gE1qGm+3n3YGO+zZvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by PAVPR10MB7306.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:39 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:39 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 2/7] scripts/submit_lava.sh: evaluate the test errors correctly
Date: Mon, 21 Dec 2026 16:34:26 +0100
Message-ID: <20261221153431.905532-3-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|PAVPR10MB7306:EE_
X-MS-PublicTrafficType: Email
client-request-id: cd28e2d0-5c9f-451c-960d-c9ed7cea6da0
request-id: d1c5df5d-6264-489e-8e9b-08df5f77ecf7
X-MS-Office365-Filtering-Correlation-Id: d1c5df5d-6264-489e-8e9b-08df5f77ecf7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|55112099003|18002099003|261021130227099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261021135927099003|261022115727099003|261022113327099003|261009223027099003|261026130827099003|261021133027099003|261026121527099003|261026140227099003|261026135527099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: kaFY3SPE++Z2br5OhEfm6iBbrYPWu5U5+ycKTEBE/H2Z6ASCXkQ1zhN/5ygLAX5Gdd13fbRak5bAxJFg0Es5SOgpoRU5PDooprGPxI1NzUX7Pgk5FckfOJ9BvoiUEn1UaJsfFi8DTyvm6pmZTm35f5m2S164nUjRPy4xwdeaTQBHzQLJvI+Mm4EOBadNINq5ott4LewQ3ZxT7jRaSjkIxdfimFY0h+rfE6quzKb8Xgjzm3XZv8qjzIldVRfUevdAcCDYCjHkuGykDw8YuoqIU3DozPcR+jBSK+Pi/sTHvzY43HRuVY3iCWR1YkUygGB7qvh5AzoFKxNQnD4qeNBrsL5aQLLn1k/yXLoI7qraD8S0QMePxwOYQUfqSnWIIIlJuCWPbECd4CaAvj6zOO49JlsuKsa2f6QSwmimRtiM++7OE/UwaNxTH+OnHVzkgPlxiXdh78/2I7Bu14+7skYWs+RdoNFSA8gVyA6SD1N9igv0zu62QiWGpggibP2sjLvLszL732zY7th3oI9vR+JrYE0AYs/D9gCqd9suXO2MpWIAWLBN+E5MjiAdNiMgbgoYm6rCqI4Fxw/5z0IXMcnYjrwQ2xr7tRyL8Wd9G4sUFqG49E3RVKZgv/znr63W3DUczhtRWQzGXArYF/Jp81ZMYUw93zTj+DDr+BVOzJFrDXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(55112099003)(18002099003)(261021130227099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022115727099003)(261022113327099003)(261009223027099003)(261026130827099003)(261021133027099003)(261026121527099003)(261026140227099003)(261026135527099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3yXov7ZcNo34xnhrENPnwJZXksxGGW2i3n3A6wfiulMKMP7dmvHuau8xOhjv?=
 =?us-ascii?Q?6/vWUcJNQ1QOXC2//yQeQdAhyV3++a9OWRjt1PaXEhqBrkmSi4CWblmFyy8I?=
 =?us-ascii?Q?q6asEb8cavRG0hkCYmoX/2pgODqyVwRcDzASzJbkjERUvITYVoFN8uCf5+AH?=
 =?us-ascii?Q?YUoMPdqr6a7Y1qHOPQvBdB9xEBi0eaziL3GSE/n5HlPxXUKx9wXfKLUQA74E?=
 =?us-ascii?Q?Y+fgwwnsMrKKMG3zrfJp69M0aYah3oZSod/4QmRb5B5i3T6mD4tfwAD8U/Gl?=
 =?us-ascii?Q?REDkkYbo8pjXL9HkIazagP0P4+JGi6RimtzP6zwiwQrgcHMf5HtVCfybxtxO?=
 =?us-ascii?Q?raIv5IEKg0eusuhPLGVYx/CnT5iYOHmEpqD4fAUYL8Yv4o5l6XOy2QPjmV0n?=
 =?us-ascii?Q?UE5gMKTOjrCwyx5uJmlfNDcV2agLOnZsMuyAM2xq+QVLcTZNkQQmWGV5chrD?=
 =?us-ascii?Q?IVEVHORA6CfHQ7J1NLsXLkjDzEayg+NyCLkizFPN1s7CI/SvPOTYbbha59j+?=
 =?us-ascii?Q?XWwhjKT5CswdGmAst2+M33jmOy5djP8/+Y2ZWO+5mP0aA7BxctHio7H4CT25?=
 =?us-ascii?Q?owBNkEnVn3f0wJQh268/El4JHgVVbz7glWCl0waVZb234Av4yqoS0dx+LhBq?=
 =?us-ascii?Q?goVlWWvfqOx4rxVcoSW0+HDpCpXSI9UOBwCr8sstAK2KQVJNhtH1giupVQBy?=
 =?us-ascii?Q?lVEvckah6apUaKHMgzw2UbXY6m4PP7V1yAxlwqHp+uCdG7QSNTtGG5Ldlb9J?=
 =?us-ascii?Q?lKA/BVR5X7tnHfcTKBMBum41nZOdPtAfaq5YBY0P6opTglJob4TNeF3tSfef?=
 =?us-ascii?Q?v9f5aBPfYj5diAQlpF89PvVbCrbk8/Z6Tr0IQLoRN/d9Ma/PCRcmC6bCVmem?=
 =?us-ascii?Q?bL23My0mkf++NpRQOw9wfxdEUlz8J4000/zkU59dL2NgOMcUoe/BY4R7B16r?=
 =?us-ascii?Q?UF548T5h4A46rNtdTLc5BdGPAFlVtp7rhqRLAxXqNxO/RfpItbiCZbAkW/ov?=
 =?us-ascii?Q?KVKMXwqGvccGC+ZqZQ8PKIWu15sUS3L7rmOF6ALLn0vcrlf5rJUQ9msQIXeJ?=
 =?us-ascii?Q?72p7B7nGhcywK7MEXf6Sh0XshOAZCTGlIDNjIGiWRaNmQuBAsgGcvzw1RuB0?=
 =?us-ascii?Q?KSFqiV7yjBvMSQ0A5pqyjkrIqwawR4QFOrD9fj350l3n0NAaZEpls8A9phi6?=
 =?us-ascii?Q?k4dkU0SlXmB9HfI78jZtfhLRCwR9jzlH89wR7HLHiwOx62QCo6R2fPDHyYiz?=
 =?us-ascii?Q?2MaXzgmIJ3jadwvthLMZkIXIU9bufh04KiHVr96rYAI/sNCPc3CKG288+B5x?=
 =?us-ascii?Q?udzqFx8cNuHqAzPmKjQ/yO5bsVHPwsUofubiebChz8YmnOMDjENSlyuXmnir?=
 =?us-ascii?Q?dHOv5aR2AffXeaUZXqYiHucy+o4HvC5uUooGIZJPyZja/fONd68k1p/HYOHs?=
 =?us-ascii?Q?M5FZrOUDtkQymo/vxtHD8ofe2jEvO9sJvLbSaaUEH3iwXdm5p+/0cwOxwoVD?=
 =?us-ascii?Q?n35bbv4ngffuu6YB8+QnBz20GrZTwZwwWx2AWVzRyQCddG1l2W5f46A97AL5?=
 =?us-ascii?Q?jzhs5rQi217jMasOCfCWbrpHze1F8RAr0t1ZDYeRMhoXPyIzBKwEpQ84p3tY?=
 =?us-ascii?Q?aUGCdOFpHBsBl2TQxkfXr4vTUdpSu/wr65TFPWTK+Rdmx3iIXr/mZHOWOriv?=
 =?us-ascii?Q?G0Wv0SyIQnMl4Qp2nFlTVBt83ypSFu6L4wZ46bGfnx3QzS2UT0HYHmgEu0AK?=
 =?us-ascii?Q?m77Rn/F+WpcPkqiyFVfyjm5+0BY4jhA=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1c5df5d-6264-489e-8e9b-08df5f77ecf7
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:39.3214
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SvEsds2E/N4jlUYr5ltSMq9GPd+VYrMeekAGa9hdnaTm/W1DewyakiYmGw7etUAwzzPwTOyZOyxHyh4Ylp/Xmsq71Ac7Oqrk6MyMJjg0h6I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7306
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25454
Content-Type: text/plain; charset="utf-8"

If xmlstarlet did not find a testcase with the name 'job' it returned
1 and ERROR was never set to true.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/submit_lava.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
index d36aed2e..cd0c57ee 100755
--- a/scripts/submit_lava.sh
+++ b/scripts/submit_lava.sh
@@ -322,7 +322,10 @@ get_junit_test_results () {
 	curl -s -o "${RESULTS_DIR}"/results_"$1".xml "${LAVA_API_URL}"/jobs/"$1"/=
junit/
=20
 	# change return code to generate a error in gitlab-ci if a test is failed
-	if xmlstarlet sel -t  -v "/testsuites/testsuite/testcase[@name=3D'job']/f=
ailure/@type" "${RESULTS_DIR}"/results_"$1".xml; then
+	local failures
+	failures=3D$(xmlstarlet sel -t -v "count(//testcase/failure|//testcase/er=
ror)" \
+		"${RESULTS_DIR}"/results_"$1".xml) || ERROR=3Dtrue
+	if [ "${failures:-0}" -gt 0 ]; then
 		ERROR=3Dtrue
 	fi
 }
--=20
2.56.1

