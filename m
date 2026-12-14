Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75845.1797257669329306252
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:14:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=USoc8B+b;
 spf=pass (domain: siemens.com, ip: 52.101.72.13, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LWdbTEq1/dOOI8JTgwdjnlt+jQ+sP+lR9yRehQnXu2CpcWCAbR9CytRPr6koNCiOE9X9Tgtkuix+Cnil2np10wDOgt/CsdoqZyp4sHEqDV3Zh67v+zdS5ntZ1/Ws/Y2p5+SkCFZRixHWuRsumJMWBXW6aDvKPEFABB1xiNrjoMTqf+JAIJB5pdZ4pxBqP0fOB+HQVqU2jLsT7ZKGfNXiV5R5PmgjcdY1o3DyFjkzW56CxImhD/axnPrgFNWRZqOncLgtTtxrmskhAuyzJvUANavVxUWed3OREI7S3OtwQiA+uLd+VKlicy8olyFPmE3CutvyMin4rVOIOj+RHI4htg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEBH1dHmRUWlSrNwy93H1vmAxa3bjlvMB03S6z2IofY=;
 b=KbFaqvhYlW15+2Tq4IqyE+nD6jDd89Jfc8chK5WNubfbF2LXN8IF/529Cfv3XkJWAHRnY1nwwd2BUKZt40t8AuTvNWjFcOQkK8hJyDOqR3sZZM1IqzX39NJa7k7BP15fi1EjMn9ihXEy7H+DuO9LsVOapq/HYQcDBYnPkcdYRHIgLELbPzX4fLREwijC7LcKiTXxVE5sDSr5DYq0nh223+4cwWvM9l1qv95Bp2f8/Y4g3MyhhFbaIkwD6zjz4C/fKGLRO2ZukvkLxqUzRNiI5AZYId/x0T7f1bo++KmiBrJGMedqOnOPc6SrHtU/+DIZqE5rg/5rzGd8HdowxdBANA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEBH1dHmRUWlSrNwy93H1vmAxa3bjlvMB03S6z2IofY=;
 b=USoc8B+bs/t8h4oQuB9vrfPBHSlrOYvofkYY160vqsbSySxyKkyZla/Mw67waKxP85EntbHiUP0/AC2ZDwPCB2OQO+lNJYEjHQFem1p5ZnbdbRV3ErcP8z9tmuB5l6sjVMje1f2c/57q1DlMTrg4B3dE5dQgOZgkv0RpT9DL3e+yi/31LvhsJuqccy/Rjpp805ufpTTPPogchJ6Jrcgk07lQfLjabhFB60GWfU3caRX4QF0uVwe/P+JjJM9x7KkRPfJzmGYsp3jvo5AXb3AMdmNXCN7I7WbMxKtzOzStN/cLsfEgjH22clXoebqKKjxdA39D+IRPo7nqFTF6ZK68qA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by AS8PR10MB6993.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:11 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:13:11 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 6/9] tests/templates: do not fail the test for an expected swupdate failure
Date: Mon, 14 Dec 2026 15:12:43 +0100
Message-ID: <20261214141246.1443907-7-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|AS8PR10MB6993:EE_
X-MS-PublicTrafficType: Email
client-request-id: f82ea802-4df6-4150-9f4f-eef9ca34cf27
request-id: eed77993-7a00-4217-1eab-08df59ec5bd4
X-MS-Office365-Filtering-Correlation-Id: eed77993-7a00-4217-1eab-08df59ec5bd4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|3023799007|55112099003|22082099003|18002099003|261102123227099003|261026130827099003|261028144727099003|261026121527099003|261026135527099003|261026140227099003|261022113327099003|261021135927099003|261022105027099003|261021133027099003|261022115727099003|261021123027099003|261022075727099003|261021121427099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: YCRupiXUkHQ3fUHQUrad/vsF+pt77xY80b5Svn6OohJNdz991v9WpmkqSj0Prclbtz/dOd1099zdsMZV0AApB4Y4wNiNn+F9fN/85Uexr1KvVw6k1qmymlyYLr5HRvrHOCpkx42mMbfaOab4AETFDtzKGMivnRKVfc3VRTJ85XVBZooSgsid/JrqF/tIRwoXe8BNwDb3NgAlzNv1p+Ek4d/Oak0b+U10mhyLvK/elGfLqe9fQSrgB2WwKa3Mj1JZXypJGtgSfnt9uIeZTX4x0KGs5now6uEs1z7iEsiN/lAvyKiWtG+YaJcmzq0KNwep9K6wDvPWDV0V9us0pcR1Ncvu1quhpHQZ4ro0pjzbvYhbzssUsys9cDKrImLdbFCFLtNn2Lwx1MSOx+c1fnBL4S0lIsq0usC/x9EyjmwX4xuscjEzL6PB3fkzDtFmzEpaKjIB+WqwhbUFvouNhXXbGQjY4jxBnW1bP73zY1UvRmgIF6k2G8MNPv/I63ITRZ5+CBR/ClERH49guuiXX0uRIjwcF5xXmZmZNvl4alQv8VwJg4a9nSkQAQCPve9GzblEChXDzBnK/5BjfMKxG3yT0pCcowXdWq0kFniq92pcPd9lr1tbwUq7giHRSvhhAC3jTviCSJXijh858AnXu5kiO4J7zmAwboBEaYBOFwqf5/I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(3023799007)(55112099003)(22082099003)(18002099003)(261102123227099003)(261026130827099003)(261028144727099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022113327099003)(261021135927099003)(261022105027099003)(261021133027099003)(261022115727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NjlahzRp3StrmqaQrljnInw8zKa8552ePDJoyOcLkgAh6gN8Tki4akmQ5134?=
 =?us-ascii?Q?LReZ3FKDWmHKAxWFV/0nf5IDVPdxcLBf6Yp4gi+l6qnZ17Er5TJowPKEpBFc?=
 =?us-ascii?Q?MSCOm51k7ySMQzrOR35l/1iKMqEdRD99Bx8WZ7prZPWRn1zJsuXQMWIIvceM?=
 =?us-ascii?Q?c5B5qUDw2fNfza5EOSjwBqxuajNbkW+voCUm2pykxrqeI+O1yq4axyMviuJ1?=
 =?us-ascii?Q?469NNM0I8haAtLQf4ftA3PlnyBtX/PjsKwbYs/GnbM5KreazAXNlva/L66GX?=
 =?us-ascii?Q?Ok4gET2jMKXeB5NxHbMmn1mPGZ4aqV15q4QGccfucWGnuWT53Cu3GCFJ2JG0?=
 =?us-ascii?Q?M5bhMzlL6ls0sC4VzNinNkEJwir3QoSf9a9w0gQwmUGTgzsqidT5g7ceBbCM?=
 =?us-ascii?Q?R19VlArHeoWxf8nUMXdEP1+CJYqBpOychAZRq5faAqbI891E5KzhwWuc3SWj?=
 =?us-ascii?Q?CetvgRpOnXnU92+0COQ+9Ji7oJLnuQzqaTOxS4NH9ewV+HZu+rrxlasYs0gC?=
 =?us-ascii?Q?Lq/FaAv1Jc3YgWK6nv1XsQuDiaS9+H9z7ZyhoT4Em/4ScKygsExZABuq1nmL?=
 =?us-ascii?Q?rgKY0X16cDStrT/S2y6ecZo3hGUchC3AdgEBV3bxZ8C9flxRQqY2DsJWJeqD?=
 =?us-ascii?Q?v0eP3gr+HElDJSvAm9gsixe5PmX38x4xsa60qpP/ZUwS88dOZlSm3GSnv9Xk?=
 =?us-ascii?Q?QHsCVS1Xh4RdizAUobhjWr/4PlEUnvUKbPddDA+F+mKB5p8nGUZUZKanomOL?=
 =?us-ascii?Q?iE6EuYEEFjLXjdfcnjaoNiwUgSQt3hF3RxDg+jHAcCcwpSOg/iWlHSmvvg4O?=
 =?us-ascii?Q?L4BYYVruKvvTn6P/3RNrOewp0vDR16toFR8oVbhDzrG5+VXOm7W8fvKdjkto?=
 =?us-ascii?Q?MKeMxHlkw6hQjBwirNftTJV+80vGRWQvwvat1MvTiPFxUbVYX1ggqcExMdjd?=
 =?us-ascii?Q?LdWdsETXaRxIxcZohaJyuSjL4qhtePD0Itp9gMlpQyzP3L9CwfL5crc2RBCi?=
 =?us-ascii?Q?3lp66TEBojX9r1DpXbURvnoCZ5hNmhtOC+xM7tukqyEtjIhZQur3q4Tafyy/?=
 =?us-ascii?Q?NJzSQZZg3L4jmjXlcGxCEvvJ1UgiE9fDqIutPqsfOnUz8zvx2l3kIqjyYIx2?=
 =?us-ascii?Q?Q8eZT8gZRcm51OirxSsNooZy3yeBFwFtWePWBHAc/A+8brynNc8MHZEjOHAX?=
 =?us-ascii?Q?szIkOaNipK6J1/udq1eYOlrXJiYwIFunX7u8lrKwiYiAlsGKq5N5dgu79qJE?=
 =?us-ascii?Q?SiE0A0JXebDPyiDSpCbigWPs3mCsTdLDzAi3kAihYKmmtVwKKtVuFwi2pzkF?=
 =?us-ascii?Q?68FkSqGuSbnN2tIJD5lEIFuOb4PWgYxb5K5Ok21iX5k3j/pta7q7Kkphyw1X?=
 =?us-ascii?Q?3L11jjQZCajP39WnEbRbJiyoq8j5jwxvwGM6HSZWmP6yiy2PmxllKJohgn1d?=
 =?us-ascii?Q?S6/jBzDXZRosWqoz0BxqQOTLnBMI3hwh16VQcx9N4b/qMuJ9ztadUimE5BLi?=
 =?us-ascii?Q?xWvp9NfU355YcIKHntQAOY55OgJKfUv9lmtueOFH9Wi+LRy01xM9vGXbZgvb?=
 =?us-ascii?Q?DM+gOcYXxwCJiiMGBz/IOtJPQi9M/WMdHIrl0+YchQuOo4Vy69Jp9WP/W3ph?=
 =?us-ascii?Q?xbQ66W3x9we9+qou3xcjyY64ejoPlv4pARKuoI5VnVAfHgxb1NmqLBmGQfD0?=
 =?us-ascii?Q?ttgV8V5iieaqG/PLlFGaS6R02EduQgE/jdA7HGfzU9bY5eCwQvzm8nwQ6HqV?=
 =?us-ascii?Q?4Oo/CiGQL02SH+fiLVD+WP+3fdCHZtI=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eed77993-7a00-4217-1eab-08df59ec5bd4
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:59.9481
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5KWGTDeEByPefZ6epYbYhRu2A84VljFFxveGV7fAcxuVi6uwplDgPvh+swsqYBKraW/hrB225Px7F3NPeIHfQYiKSz3gDXUlf1c4XYLrojk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6993
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:14:38 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25383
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
 tests/templates/swupdate_corrupt_swu_artifact_steps.yml | 6 +++---
 tests/templates/swupdate_corrupt_swu_steps.yml          | 4 ++--
 tests/templates/swupdate_same_uuid_steps.yml            | 4 ++--
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml b/test=
s/templates/swupdate_corrupt_swu_artifact_steps.yml
index 043867e5..9a3893d7 100644
--- a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
+++ b/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
@@ -6,7 +6,7 @@
             - cpio -ivd --directory=3D/root/swu < /root/cip-core-image-sec=
urity-cip-core-#distribution#-#architecture#.swu
             - dd if=3D/dev/zero of=3D/root/swu/cip-core-image-security-cip=
-core-#distribution#-#architecture#.delta_update bs=3D1 count=3D256
             - cd /root/swu
-            - for file in sw-description sw-description.sig cip-core-image=
-security-cip-core-#distribution#-#architecture#.delta_update linux.efi; do=
 echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-se=
curity-cip-core-#distribution#-#architecture#.swu
-            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribut=
ion#-#architecture#.swu > /root/swupdate.txt
+            - for file in sw-description sw-description.sig cip-core-image=
-security-cip-core-#distribution#-#architecture#.delta_update; do echo "${f=
ile}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip=
-core-#distribution#-#architecture#.swu
+            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribut=
ion#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
             - cat /root/swupdate.txt
-            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; =
then echo "kernel file corrupt test verification successful!!"; else lava-t=
est-raise "Fail job"; fi
+            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; =
then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-=
test-case corrupt-swu-artifact-rejected --result fail; fi
diff --git a/tests/templates/swupdate_corrupt_swu_steps.yml b/tests/templat=
es/swupdate_corrupt_swu_steps.yml
index 3cdb7930..66321b0b 100644
--- a/tests/templates/swupdate_corrupt_swu_steps.yml
+++ b/tests/templates/swupdate_corrupt_swu_steps.yml
@@ -4,6 +4,6 @@
             - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#arch=
itecture#.swu --output /root/cip-core-image-security-cip-core-#distribution=
#-#architecture#.swu
             - mkdir -p swu
             - dd if=3D/dev/zero of=3D/root/cip-core-image-security-cip-cor=
e-#distribution#-#architecture#.swu bs=3D1M count=3D5
-            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt
+            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
             - cat /root/swupdate.txt
-            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/s=
wupdate.txt; then echo ".swu file corrupt test verification successful!!!";=
 else lava-test-raise "Fail job"; fi
+            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/s=
wupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else l=
ava-test-case corrupt-swu-rejected --result fail; fi
diff --git a/tests/templates/swupdate_same_uuid_steps.yml b/tests/templates=
/swupdate_same_uuid_steps.yml
index 83290552..248c8606 100644
--- a/tests/templates/swupdate_same_uuid_steps.yml
+++ b/tests/templates/swupdate_same_uuid_steps.yml
@@ -7,6 +7,6 @@
             - current_uuid=3D$( cat /etc/os-release | grep IMAGE_UUID=3D |=
 cut -d'"' -f 2)
             - swu_uuid=3D$(cat /root/swu/sw-description | grep IMAGE_UUID =
| cut -d'=3D' -f3 | cut -c 1-36)
             - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
-            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt
+            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
             - cat /root/swupdate.txt
-            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; =
then echo "test verification successful!!!"; else lava-test-raise "Fail job=
"; fi
+            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; =
then lava-test-case same-uuid-update-rejected --result pass; else lava-test=
-case same-uuid-update-rejected --result fail; fi
--=20
2.56.0

