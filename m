Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21487.1796911428456771245
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 06:03:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=RP85YfM9;
 spf=pass (domain: siemens.com, ip: 52.101.69.24, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U/e+e3EJyWzqqg8YvUR2tu2xJbLDqH6pR6xhnIxhuLtSVBM8y9a2iMIgKIMENOLTuSgxc7ls6ae5cSLYysyqDG7OfD6jUrSCT4yKs+KE6T3cB+MZzcGvhdv4gQrzSAHH2mBtugcINZQQXeaHBFBaB8mvspmRMzYLdF9XQZIZ+xYaWCauhP6/ucGdPCbqQkiO94wehAeX34w4vA2ONvUw435vzM+NVyB3kOeVn+hZDOpsK65is9VXfH3PAoeurpPpEfn+lx6/cNVJJzqmgC61zWQUv2OCeygvrSq0/JKXi6rnkBO2Fm07gKmU8Kiac+XwhovgCB148/Ww7ChsH4oozw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NfePRn8o69ILB+ceJgtuQ1PE8Fpl+H2GBULeGpsVX1M=;
 b=zVzv9HGjyxcdYuYjBnzvK27ahRzIwCen7HgrAKGy6FO8b1yEg630XonSySNTMEaVLWeNnmNvhh7aE3GQAWfRnUGsTtXp8jqlv+HXW8DM99r6K/1TkFr14PwqDOQCWVd5aC9IFTgqEOfa+cfNQnFDxr0QaWH0cv8sNhU1vbseVbDPPGCo/HIWYMi6FQ11+MNOzdgq/EmrsYuXVah2OCa5yQBqezF02lhjK/iMmUoQ0z1xe+tIPrR9yPnEqbe9q7gHzZ5YIrAyQFR6xCppKvm1ZYhIZhpDKZLdPhupjsp/CpAs7tHH1P+WL257HFLpInuVMZbfXHb5yL2eL+W18HnNkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NfePRn8o69ILB+ceJgtuQ1PE8Fpl+H2GBULeGpsVX1M=;
 b=RP85YfM9rucjq9AmPphcQIqTN0JqL76CVoR3C60E9U35JaQnrzSPpD9eXMx1Ifl8yapsjbHOQf+pr+nK5GzXSBEiTktpn8TPpoQudAl3jmDCVWNsbVmfkSKbalqR6UrIQtOPgNn2XCVgeVEdbp19S5Ts9iPvAk7rx19h1A8n3S6eSXYpNvfxUTKj8/rA86SrXbDiM4qVkzOOIlpB+QVEufKF9U2O78iA1YkR7cMNXUsLKbaLQkS246n7xqQ5iUoRTcRpefNDy6ITngWo14DSTWfu+FFvtiUI+UfzkuMBZcg0CH7QS//WRFpNWHIMwon48y82MiWjjX1nrru1So+XWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB4PR10MB7470.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 14:03:44 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 14:03:44 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com
Subject: [cip-dev][isar-cip-core][RFC] Check for sign_script with exec_cmd
Date: Thu, 10 Dec 2026 15:03:28 +0100
Message-ID: <20261210140328.3082789-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: BE1P281CA0084.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:78::11) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB4PR10MB7470:EE_
X-MS-PublicTrafficType: Email
client-request-id: d8abdbd2-f04b-4c59-acd1-966b0ca3c41c
request-id: cae30f41-ef46-44bc-c90b-08df56c66738
X-MS-Office365-Filtering-Correlation-Id: cae30f41-ef46-44bc-c90b-08df56c66738
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|55112099003|261028144727099003|10067099003|261022075727099003|261026140227099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261022115727099003|261022105027099003|261009223027099003|261026121527099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 1gBjAXYFKKKk1Dro3QPMSS2u0DPf2Uh1G/HsnIUSZwP7yHqnR4owUVbJdQfCtYBvTM1S6edcVNkpwZB7g4MElAtBm0RnGvGahC3To6qyVYDfzQ+vSUzVkz58m6AdAt4dQGYhMaMmLku2SKfjSjtiX9CDcV0ThnVW5GcNPRr7I2xq9OGRvIGjxNw6qr36wdrrYH2Pqai1mpJ6SHTQXtt6kPceOd/+qz2iJVHyBNYpS6N4IXkhNCPpQpPG+Bey9ZBNLTUrz4UwXhoWAKgpqvoUNxzRhG952VHp+GBWblEAPG1XDsy/XsTHDdQp0q0+kH9i26pOsNzUpOz15Xgb6YSkBOEgiN+mbcVB9klDCqY3kbQUFAKIIPN/z3INSNsdow4Vkp5MFd9e5AfhZnAkkn2wa/Td7Gbe+/oAsBTgv1UywEfBAaXqlyridSwVm4T7GDWlwLTgsm24cRBqcNHy/r18pCpWLQdNw6xReD4TvOywx/VV3L2mSoTeRN5DCU6bARExz75Vz7weX3PTvr/LPkXeJZRVH1H1+ELlXY4unLKNtNiZPSvDOLk3AH88Z2Cav1DNtoEwg4qP9l25zm4C46QepJ7w+49ODZQlOaritahRLXZOQDYRayCy5GEFwTFs5I0ujcWIrgpUgPqnpZ50leSGBlyvmye/nyJbIvt97tBU660=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(55112099003)(261028144727099003)(10067099003)(261022075727099003)(261026140227099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261022115727099003)(261022105027099003)(261009223027099003)(261026121527099003)(18002099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yVA6XvpU51V+Unhu72H5S6g22YlSADsUiGctlbwoCXQULJ7gV1JrCM/JzF1p?=
 =?us-ascii?Q?n1vIgARPDMivPh+HXmyvpyuYqdUb5OiHRzZQi4NVh/XTHH18ei6zwaBlx377?=
 =?us-ascii?Q?nsbhY7Qfz+z+M8j/RM69C1zW7scyuefFum4OSpjG4IyGfThBtYShVnT0sOZw?=
 =?us-ascii?Q?Dsh3hizsdGlkxhdIyJzSrzfQJ+iVnIqZsPkIYnIPD3BX9SZKOwfxZ+90qCi2?=
 =?us-ascii?Q?YpM1ENCuzEg9D4QAodhXbtf+bR/FeAu30To+oSEYnlvooTWqbeffjzhthEdg?=
 =?us-ascii?Q?mVd+9OwkXWfJER5S2yTDHu2RMiXOXp1wFehKX2+bZLPd78iX5Pm+YzNJ0MtL?=
 =?us-ascii?Q?LZ9gW/EOHqNPvc+WoxkU+dd1vTvxMmMP+EPRTScplCcMdSdasHGPqbuPE1Vk?=
 =?us-ascii?Q?pNAbPpXwZ1QvDNe/omSLCiAeEtGGKF262DaO8SfZ+4yqRQI7o9iXrsAlYm69?=
 =?us-ascii?Q?Tx/63UcWGN7WtJLgMvv/a8qvl4E0CMyr09AgpkOZ1rIqxHQ+wtuO+/njnrxz?=
 =?us-ascii?Q?ZIfWoOiZqlDkKIrq1z5f3ZlQdM4RJg59PsSQS+coLKsw2LiqnL6ACwG79gSE?=
 =?us-ascii?Q?SGAp/m4s0iAiTIdHjDJnIMiBCyAXFc6wran98OHF97AQWIQ7Sxzov5Fp3PXu?=
 =?us-ascii?Q?D151xwLT9bLiY/+vDfsFZ5WpOEeH9Bj0WzaERUdo4gVWVbwvRanxEQjNsS13?=
 =?us-ascii?Q?hE0l1pWd/aOzxGPX0M8Az9jTrnVHkdaUWw6ivofODfAnOWdKX9U9EASUwYq4?=
 =?us-ascii?Q?Br4peFLCNvHkdNVU7u00yisegO7ZbEKL3xFBsKpvZqifBEbHHfJgqDr7SfMW?=
 =?us-ascii?Q?ZpQ9FApVVR4FMmySPjN1nB2PeBM2wNTQH9mqcAP2CZzC3+zY5F16D04C0BTf?=
 =?us-ascii?Q?Bg5ZxNGBqzfaOBg5mF97dwvmnIseivTV8HejYGuoiA2Bc+HMom1joXUOL3ZB?=
 =?us-ascii?Q?sj1gi2uSdljRVVn1FQRpLspeQbu8LeKYDpNkKgWe4vpbDs/lHo0X5Eh39xzu?=
 =?us-ascii?Q?EFDcRfg/6ObdPAK35Gn/EA37u/GPayj06Exc40nuNaUbvcF4Aw98NhZJ72p7?=
 =?us-ascii?Q?pY+caoV8j80yKGSmTTL345oWVkoB4HM1q9e4l6HIJltNCr/EtHkEmBInJcVR?=
 =?us-ascii?Q?yenhfvhYLUvCW41V1PZHuOcPi4U7H8eTsURT6TM6RZKkhMjdWh2GfGVoV6WA?=
 =?us-ascii?Q?rO9iuyjw/vKn0UyfUm4l1BEkENL5I0G3aibZxj1KsqbYh5xHmyLg2KSztm8+?=
 =?us-ascii?Q?GIBIx+DofvN7S3jWumft3Gq3uPUMKqrzUwVcjghDmYBj2sSE3Ptq/j+p806W?=
 =?us-ascii?Q?aeraNybpPWkJuMBXfKciTsn00ukVvr3KjRq7U+Gc1LtOONkyVT73vfyJcsck?=
 =?us-ascii?Q?fKftEmZ9fvGRFzsJ5LuZKCcvxO7hH6pHGtF2HIcJWAlCaqERd98YuJv9Lk3z?=
 =?us-ascii?Q?SlRbEC8GgTTCHKX+LcDh5iIRs5c+QSiy31Yf3r/za8K2mEPLYdIHV0EmEx/3?=
 =?us-ascii?Q?4RggE/o6ViVtodMcdI1AjX0/z+SFOlZiw6lF5vKdWqC2vpRGhnCTfzQUBwQ8?=
 =?us-ascii?Q?IjSGhThRS31qtxqQCCEmBSWg6oAuNNAcLKhL+7ZKiQKqAZQ6k2DCx9K70C+/?=
 =?us-ascii?Q?hJDGNqnZfsd8fk+/3PlGJ8S1eps32bKwGN4iC8QRkj1FkTPRBSRDaE733hmQ?=
 =?us-ascii?Q?hnoLo6WrV2oQ/KXlDXKFLAwXC1gmU44fjYxWzWPRdFqOPLw47MuWa3Tthtbf?=
 =?us-ascii?Q?tF9HhvwFjfe2/NSD8ZVVZAcL68gvK4o=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cae30f41-ef46-44bc-c90b-08df56c66738
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:03:44.6658
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3n6gDyMGeMNSMCYFhBiV9wtusssa+DBJZQWfzlFgJQJnyCqZkM1tg9xlor25etcNBHi/xttsuEH09Dst7bSA/NJGa8Yze2r7Hj+YTWrkf40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB7470
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 14:03:53 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25323
Content-Type: text/plain; charset="utf-8"

This is in preparation for moving wic to the host as os.path does
not check the native rootfs and therefore the following error occurs:

| INFO: Creating image(s)...
|
| ERROR: Could not find script /usr/bin/sign_secure_image.sh
ERROR: Task (/work/build/../../repo/recipes-core/images/cip-core-image-secu=
rity.bb:do_image_wic) failed with exit code '1'
NOTE: Tasks Summary: Attempted 370 tasks of which 312 didn't need to be rer=
un and 1 failed.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/lib/wic/plugins/source/efibootguard-boot.py | 12 ++++++++----
 scripts/lib/wic/plugins/source/efibootguard-efi.py  | 11 +++++++----
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/scripts/lib/wic/plugins/source/efibootguard-boot.py b/scripts/=
lib/wic/plugins/source/efibootguard-boot.py
index 33ca8db8..6f0d6b33 100644
--- a/scripts/lib/wic/plugins/source/efibootguard-boot.py
+++ b/scripts/lib/wic/plugins/source/efibootguard-boot.py
@@ -347,7 +347,13 @@ class EfibootguardBootPlugin(SourcePlugin):
     @classmethod
     def _sign_file(cls, signee, source_params):
         sign_script =3D source_params.get("signwith")
-        if sign_script and os.path.exists(sign_script):
+        if sign_script:
+            try:
+                check_for_sign_script_cmd =3D f"test -f {sign_script}"
+                exec_cmd(check_for_sign_script_cmd, as_shell=3DTrue)
+            except WicError:
+                msger.error("Could not find script %s", sign_script)
+                exit(1)
             msger.info("sign with script %s", sign_script)
             orig_signee =3D signee + ".unsigned"
             os.rename(signee, orig_signee)
@@ -355,6 +361,4 @@ class EfibootguardBootPlugin(SourcePlugin):
                 .format(sign_script=3Dsign_script, orig_signee=3Dorig_sign=
ee,
                         signee=3Dsignee)
             exec_cmd(sign_cmd)
-        elif sign_script and not os.path.exists(sign_script):
-            msger.error("Could not find script %s", sign_script)
-            exit(1)
+
diff --git a/scripts/lib/wic/plugins/source/efibootguard-efi.py b/scripts/l=
ib/wic/plugins/source/efibootguard-efi.py
index f84c61a7..fa2f5028 100644
--- a/scripts/lib/wic/plugins/source/efibootguard-efi.py
+++ b/scripts/lib/wic/plugins/source/efibootguard-efi.py
@@ -168,7 +168,13 @@ class EfibootguardEFIPlugin(SourcePlugin):
     @classmethod
     def _sign_file(cls, name, signee, cr_workdir, source_params):
         sign_script =3D source_params.get("signwith")
-        if sign_script and os.path.exists(sign_script):
+        if sign_script:
+            try:
+                check_for_sign_script_cmd =3D f"test -f {sign_script}"
+                exec_cmd(check_for_sign_script_cmd, as_shell=3DTrue)
+            except WicError:
+                msger.error("Could not find script %s", sign_script)
+                exit(1)
             work_name =3D name.replace(".efi", ".signed.efi")
             sign_cmd =3D "{sign_script} {signee} \
             {cr_workdir}/{work_name}".format(sign_script=3Dsign_script,
@@ -176,9 +182,6 @@ class EfibootguardEFIPlugin(SourcePlugin):
                                              cr_workdir=3Dcr_workdir,
                                              work_name=3Dwork_name)
             exec_cmd(sign_cmd)
-        elif sign_script and not os.path.exists(sign_script):
-            msger.error("Could not find script %s", sign_script)
-            exit(1)
         else:
             # if we do nothing copy the signee to the work directory
             work_name =3D name
--=20
2.56.0

