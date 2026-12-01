Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=ZnKR1sAI;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wJPeR1ppkZrQA6iz1vHfIWZQKsZ9lSgvUr5YYPjKFBa1ov6e2BQlNRAUAINL9/GZqwPxUYDTNCVHLb/JHibE2eXbz51MvQjl8WFUeiMd+ynJtoq4N4yu7JjksCmDrL/dA7WAmPy+b2fZcNUPk3RUt1koipiy5Udu/kvdps7cKVbdnunPltEuAAQ+D8iLrj9CpQ9Jy0PRvgnDOhVEmBoPj+6daJs12jjafINCSyb0x8uhEm5Kcg1lcV2HLyRHmBKmhffMqLiYN9sft8i5r2XkLtpsV84tiOEzqxQR1dubXyEJKf6jwYQgUiXMRuLgBjX1JyOAhz04d/8u7mmtB/0w8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=himIWnCql6bRVjpRHANnsOPizsqMH/UE+YzWpkJLI+k=;
 b=Ye6c1FD09UErGzy5LwitAhC58tn5ZfOVVsANOOHWKQ6dSTCCAx7aoHGgrINYv5BTlrps4QQHvyQFAJlBffbNaNcRbeFSH0OtOa3KXTeuvmSLjRgcDbOHrckfTZXNkzWihL2nVmCx9exEgd7u8o87PM/7OD7iwIegH6iitUnyPYiuaXrDXksnCpAt4pN5ZyzuGq5Xt3kuoUbvPKRBTPY8e7EFkGODZrUJUND2aznilf5Rk0JoPIebcw9O0rRfLs0qPlRYeaUR9099txTtb5iUfoPKIH3GC/icCGi2XMMMfVZdvmimj5AkvPCp69zGspH1fVcvDDmCV0OHyDI2l4oBMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=himIWnCql6bRVjpRHANnsOPizsqMH/UE+YzWpkJLI+k=;
 b=ZnKR1sAIAT8obmcOKAXwqN7L+kTSGOUfhu1O3T5SeneKrm3JSukc+GeneEI+m8rQdKhwuyQiywoeEYlNPdBlHKDGQaIA25JDtzD0/2fg58IoNdsMAg9lEVFXQrF8iNQbcZ+wSE0K0XbqOYe3hqrqjgNNb3fpMnbGYQ372zEiqQFhb8+IbR4hG0OhKkS9XeD6YIayGS38ooNhPt5H+mB3gtxHH9/OqQVuMrpdbD4IQwh2RsyAOHtlYg5q+VePrFFD0JKPEAng+ROVz6wWEaGwaiZJgqIeqeXi+WseYDNM8b27ySujdB8DCWTNl+1bazUQeccJNSpaj9AyUjP9Jm5iBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6619.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:16:06 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.008; Tue, 1 Dec 2026
 14:16:06 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v2 10/10] tests/templates: do not fail the test for an expected swupdate failure
Date: Tue,  1 Dec 2026 15:15:52 +0100
Message-ID: <20261201141553.379881-11-quirin.gylstorff@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: 49d7fcc9-2b3f-4fbd-c409-08df4fb5a394
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|12006099003|261009223027099003|22082099003|18002099003|3023799007|55112099003|10067099003|56012099006|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261022113327099003|261026121527099003|261022115727099003|261026130827099003|261026135527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: KnnR3JL0ZssiY2j1eCj8rgzmtxPh8ARU0ETKNdHQZAbLfzL51mQjuDfOVlktW456riJTc52hdO+GFd4Eo5jjutCQNVl53GcpISAOo+Ojzk5cIdiWR+M2SDB1Q1PwvYUTHgFy2KHYTHvR/IRxDRhbMTJ2HhVLVczPBcmUTG4u0/wI0ak0q6rqU9q4GhPncPkRuXZDL9HUSXKTa2nxynRFRSbYQyG+GIDt/Msk/z6uLjeT7Od7MaAGIgH6K2mHzFzIQUBvv5pfYQ/sMDikFDxFzC7Hile9so3EX/79On5JcQby757Mb4PrHQab8HgjiL+Zo1NkZN8j/YR6SPG2Pub2a531NguqwncAPgrVXqVNXOowMMMQN1WxPxV+JA0Txbi+oKhITC98QtToVgqKSmwztNbzEXCVArjvuMUXezhMs86CG1kdbsJwisTUtSIvOJXgwR7ul2fnFiMvpaboNrQJUSeNHYNZsIPWu6rktxLp2b7UO6A6OMPoTAe1Ok0n4Z66C1/eKT1oUwFKsIsd21I1MTSH2JAB9yfjlapvubCBH09r4BYb6J+R640rmfvImKLcA2bInYzct4wAYE5Ggg4cHsZ2qrTRXTasmUP7rPhFxW6FYX4TTmuD5S5HBW6muCYf2RY7VhEOwhePXMNvVJQu9bH1dP5+lcmQAqyfp4PkZQg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(12006099003)(261009223027099003)(22082099003)(18002099003)(3023799007)(55112099003)(10067099003)(56012099006)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261022115727099003)(261026130827099003)(261026135527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?in/x3rHHG3thBXX00hqDyFDb8WKnSPTEiIz1WXAcP6HNHvZlElJhwgmiz6Gd?=
 =?us-ascii?Q?4fSWOLbXIres96L5NeRFFq7IsMLeSx7IolPYJFPsUGsaHXOo9WwqR+mN3DiP?=
 =?us-ascii?Q?A4SVl5dqbP0QuvN8jT2/scbp4ciSUqgtlOXfCdngD/lct6iO0RRejv5zEGgj?=
 =?us-ascii?Q?y3FZzwTLekoqlHBTPT0cHQeb5/l9UhOwMBobOgJ9+WMZqPejb3HoNPwlUla4?=
 =?us-ascii?Q?wJamxMkLqamHImb5AD5hp19sUtXPsJt6PvL5RS8GE3Gp2x0FoZxZcDgiB+O1?=
 =?us-ascii?Q?DidnPbeCq+mTxp/hapF/dQf1BUUaeYJC4Dg7U5+XXx/b3DtlMbtKrcUNw2MM?=
 =?us-ascii?Q?ccWjuSBB8oPj/kmfC2gDBLzEMxDCOJimvVAIuXwRtfERN5xUgg9EhvUVBjoa?=
 =?us-ascii?Q?BWNy7xw5juRWaiUSlwpo0tIeRWG5m2WdmVPDIVlnqO9eESNhfoY1/sNAi4u8?=
 =?us-ascii?Q?is5lb2yir+xTx/vXxl/L3dI0X1ROT9EOoAmbvqr8zhpXfl9sIRD9csx/zAkL?=
 =?us-ascii?Q?G8VSfPSE0pHjOrdPJBWza002yGf3Xtfl8DVw5BPJiZQL0rtvb0qcPDWHLDht?=
 =?us-ascii?Q?XJIrUVBIOEgINCC/V/QhrdAzjdLcFNKeoTf1CJvEBlJZOOtji82HvTTx4n4l?=
 =?us-ascii?Q?2ah8ydwgzdlIYnE1jxwdtR1ortwpGrItMYB9mKIEANrH84Kas1FnSu3G2sO0?=
 =?us-ascii?Q?1o5q3WWgfesQ9XWvSsnBYog1cz8og8vMuBbY2+yYImDpj9iJVPNi0/ihvuDh?=
 =?us-ascii?Q?enovBKu9tEnCXzyCYglXUcbzzM6k6Lh839Qwr73xdSGainBoAzh84saucu/C?=
 =?us-ascii?Q?8fLJ4uvwV34H5JsfEYS45+jTa+cnGzzc42zHUvqeqJoqh9mPtgP3CUPd8+EB?=
 =?us-ascii?Q?PK5PLER+uxPvTb8foby7DMl6rpXILoJ6gY9dhL4Q3wLTkYaF7cgibwDAGgmg?=
 =?us-ascii?Q?2B8oj9gnCAjt6RIfpdnIWTmZFS45RmsSBCmTjQrShzqzbIK0equU6SqbYIZl?=
 =?us-ascii?Q?a44h8gdoIEZOzBjMZ/rlMn6QZQBRxQtdvi28TIVeuud08TQD0PCOhQS/JBbo?=
 =?us-ascii?Q?0RutpeZuccCuPYz6J1dFAkSxJnF7gAHbuYTxfEpDpf5++gwOplbJPKB9QA5T?=
 =?us-ascii?Q?SG5uuMg48h4rlZhhbSxK/q7HasUg52FgUFbScgkiFPvGGhBuBSr7WKWCg+gl?=
 =?us-ascii?Q?vMoOyAJ/aTYqcGmG3pxJK5Hz4YSUtfJqRvjXJMrlYvy3BiZAYtTfTKZVyrwt?=
 =?us-ascii?Q?fEElLDlc1Zuw3vGQBx1z4+T2a6KMNTxAg5yEXqxXsDnABp1brkFK8+hDeDWb?=
 =?us-ascii?Q?mjGnFDYmZELmu9a9FEUxDI8T06DS2BVpn45VbKgP49rQlgCMRu8TYb7pl1Sc?=
 =?us-ascii?Q?pc7eelKyNXTl0KZUxQ81XE+UJiHnBWbe9swdN4foS1TTffzfHquADq+Y81/b?=
 =?us-ascii?Q?vv+P5zYxvxT2EHAlAmxeaohRGBhjxcewSAR2bJfcM9w2lp5nNWICnRoT/JVk?=
 =?us-ascii?Q?c+xRGviLkef7q/Ba4wvnAvySQuLEx5dZv1QSd6CP2agc6FXB9UhZPQ0QR+P0?=
 =?us-ascii?Q?xKnFh4HL4MYhtij1g4ckToGGJxfOE47u0mfVmMHWT244MJtJbJtR1oKQUpM3?=
 =?us-ascii?Q?bs5TlAdTXZe6TyzXO6T8LT2bVzrIBU1xTfvvs1fxGTT5OYoi4BwAmXWZB3tm?=
 =?us-ascii?Q?TEJNxLblGTlayRCUu4+b/PKSCAaH3m/NI1hZErbEWsP7Jb/UUA3e0rmvk3o0?=
 =?us-ascii?Q?cloZ36yC+o88zjxu6+PpjF9UNzDNw0w=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49d7fcc9-2b3f-4fbd-c409-08df4fb5a394
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:06.2962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +nM5RKBAxJcfLkWLzqTj/F81AVaPIWyMVQaZy54qWSJBG64rNnfGcQOLMgJQASpwlxb1NelcIJbSvSzmznrqpMCDVj2KMyiAmTWFEvwjCwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25262
Content-Type: text/plain; charset="utf-8"

The negative software update tests expect swupdate to fail. The LAVA
test shell runs the steps with 'set -e', so the non-zero exit of
swupdate aborted the script before the result was checked. LAVA then
marked the unfinished test run as failed although the job did what was
expected.

Ignore the exit code of swupdate and report the verification as a
lava-test-case with a pass or fail result.

Also in the corrupt swu case linux.efi does not exist as delta updates
are used.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 tests/templates/steps/corrupt_swu.yml.j2          | 4 ++--
 tests/templates/steps/corrupt_swu_artifact.yml.j2 | 6 +++---
 tests/templates/steps/same_uuid.yml.j2            | 4 ++--
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/tests/templates/steps/corrupt_swu.yml.j2 b/tests/templates/ste=
ps/corrupt_swu.yml.j2
index c610048a..64b4ebf6 100644
--- a/tests/templates/steps/corrupt_swu.yml.j2
+++ b/tests/templates/steps/corrupt_swu.yml.j2
@@ -10,6 +10,6 @@
 - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloa=
ds/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architectu=
re }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }=
}-{{ architecture }}.swu
 - mkdir -p swu
 - dd if=3D/dev/zero of=3D/root/cip-core-image-security-cip-core-{{ distrib=
ution }}-{{ architecture }}.swu bs=3D1M count=3D5
-- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt
+- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
 - cat /root/swupdate.txt
-- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt;=
 then echo ".swu file corrupt test verification successful!!!"; else lava-t=
est-raise "Fail job"; fi
+- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt;=
 then lava-test-case corrupt-swu-rejected --result pass; else lava-test-cas=
e corrupt-swu-rejected --result fail; fi
diff --git a/tests/templates/steps/corrupt_swu_artifact.yml.j2 b/tests/temp=
lates/steps/corrupt_swu_artifact.yml.j2
index 9a497834..62dfc271 100644
--- a/tests/templates/steps/corrupt_swu_artifact.yml.j2
+++ b/tests/templates/steps/corrupt_swu_artifact.yml.j2
@@ -12,7 +12,7 @@
 - cpio -ivd --directory=3D/root/swu < /root/cip-core-image-security-cip-co=
re-{{ distribution }}-{{ architecture }}.swu
 - dd if=3D/dev/zero of=3D/root/swu/cip-core-image-security-cip-core-{{ dis=
tribution }}-{{ architecture }}.delta_update bs=3D1 count=3D256
 - cd /root/swu
-- for file in sw-description sw-description.sig cip-core-image-security-ci=
p-core-{{ distribution }}-{{ architecture }}.delta_update linux.efi; do ech=
o "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-securi=
ty-cip-core-{{ distribution }}-{{ architecture }}.swu
-- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ =
architecture }}.swu > /root/swupdate.txt
+- for file in sw-description sw-description.sig cip-core-image-security-ci=
p-core-{{ distribution }}-{{ architecture }}.delta_update; do echo "${file}=
"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-cor=
e-{{ distribution }}-{{ architecture }}.swu
+- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ =
architecture }}.swu > /root/swupdate.txt 2>&1 || true
 - cat /root/swupdate.txt
-- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then echo "k=
ernel file corrupt test verification successful!!"; else lava-test-raise "F=
ail job"; fi
+- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-te=
st-case corrupt-swu-artifact-rejected --result pass; else lava-test-case co=
rrupt-swu-artifact-rejected --result fail; fi
diff --git a/tests/templates/steps/same_uuid.yml.j2 b/tests/templates/steps=
/same_uuid.yml.j2
index 404726dd..aef64ca2 100644
--- a/tests/templates/steps/same_uuid.yml.j2
+++ b/tests/templates/steps/same_uuid.yml.j2
@@ -13,6 +13,6 @@
 - current_uuid=3D$( cat /etc/os-release | grep IMAGE_UUID=3D | cut -d'"' -=
f 2)
 - swu_uuid=3D$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=3D=
' -f3 | cut -c 1-36)
 - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
-- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt
+- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
 - cat /root/swupdate.txt
-- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then echo "t=
est verification successful!!!"; else lava-test-raise "Fail job"; fi
+- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-te=
st-case same-uuid-update-rejected --result pass; else lava-test-case same-u=
uid-update-rejected --result fail; fi
--=20
2.56.0

