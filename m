Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75848.1797257676185743667
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:14:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=kuPjrAtl;
 spf=pass (domain: siemens.com, ip: 52.101.70.68, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a0W70BQMRvZrQ+SoKjPLcZNGmDgihX8rMap1bfOPd0YD37ai5jgfILvZJbBhjc8g6sfySK0cC1GusfYQ3eGoFvavE1RVYwbqZOx5qsYk4H0hEVO9uTX0d4/IgiPHTKuA1xXMkhmtN/ibONjo4QSzPkmo/kUmiZn4TMEDWKgneLM4WLKqVP2L0mm0HkPN8bz3vfkJt+TXeIDDVjYxU7+/7iEEc3AVFINpy2iuYIl7Fpi6pS36VacvLCo/rJlPt2TMphqTfqOa+o2W79Hb42LdCPIqKjK9a6rlryho8cxmNTFnZvIfdn4Mmrk0248Ky4Bz+o2HA41pymulkJYaKfM9jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tuRCsU9yl8h6a39XV1e2V7ZEgI+iYKfw5gUUqdJ97vo=;
 b=oTuguVVcPh/BuB8uUxf9jbF1TWiPXy+8gZxy0SgORUT8yhIHNpi8hotGtC9Fc8XoGjTsDHzDHeXGSpFkLkejD4OAi2U+6UC/FPPBmJgsG+N3ImXcPI/VHDlgCpsuGuzrgmLZpWP7staCL6fg5bsVU2Nuk+HlBhn0m+Is3yaUbXilGrQ1Euy3FV1clv7WMCQ8SErB06DAyxDhmQJRWKp5Pkyq7t9q1dy/NKkfElHFm0mQIF55DdFIJja9rUduKODvblzMQFyG58nXoRUtk9f5uvUb4y/vx+7vWV4xMD7zzd85m25MKKK+AxfrGejxr7C05tIhfGhmz6eQXpEPCnq33A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tuRCsU9yl8h6a39XV1e2V7ZEgI+iYKfw5gUUqdJ97vo=;
 b=kuPjrAtlYXUj6fz3PaeegtAIJI4SlSN3Y+/VtXqrpwii4jjABedspS4xNklPripSX648QKxT45mJJ4bLhk7QVPSqJatYaIfpuA1vjiy3qWg5lqIxHyYA6bmQuennwfVSwx8w67zSYczGVB6wec7SF2RM0XY8R7yA5gv+sVApLu13Ya0zrurFuKIv1rSPBWPH5iGZhSqBmUSo5ItQgwOrv1oMD71jzRHk4vY26oXLvpSVAyGz9Gt3KZDP5E7bI4SWsn4Bw9imvSuJZpId6vLnTwhcqTP4S+BkprCRiEgMxNUYPg3n6St8SlUowIy3u75CD5qwaQQyxxXstT52B42Jxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by AS2PR10MB7761.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:16 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:13:13 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 8/9] scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
Date: Mon, 14 Dec 2026 15:12:45 +0100
Message-ID: <20261214141246.1443907-9-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|AS2PR10MB7761:EE_
X-MS-PublicTrafficType: Email
client-request-id: 10f1b2a5-77bb-4bc8-9863-8fa64c881189
request-id: 7ea9427c-af0c-4a92-e1be-08df59ec5cba
X-MS-Office365-Filtering-Correlation-Id: 7ea9427c-af0c-4a92-e1be-08df59ec5cba
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|55112099003|22082099003|20052099010|18002099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261021121427099003|261021123027099003|261026130827099003|261022113327099003|261026140227099003|261022105027099003|261021133027099003|261021135927099003|261021130227099003|261026121527099003|261026135527099003|261022075727099003|261022115727099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|6133799003|261009223327099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 0ZwsSyrU2LDhx4sn/Qbit26pwGP5CBkVrHJWQtoWl4xQjj8Az/K24Ztckp3nqOyhTeWGcVY/InPopGyw9B07xI9h92trhljYlHrezBWSh1HhxEwU2ToHqbHgXnKbFwJeoun7t6VMZdQsuIw6ggSyu3haFFyBCCC1Ni2Z9iET6OXzraoGx3s/832HE79BfWuD/NXwlRXoXJHor1G8TG8s7TX/pCXCI8RiBVgnAEvC9IWXIB+yi1ha8niiropg7MYT743ycQpbMS1kJ7672Z02h1fbx7yAvLDbCHUbOBJ5jLbkVwZdqVWQFVTlQuHK04Lpu71ZSodSj0rC+EcB3+sVGg3ug/poJK2az1D5hNXYYfqkDSAnmugKSct+oNxQrir5oWyujKLP/z9By7mpJfI5/yFCl5Zp1ZesUnZ5BLN0VMNb96DqSV/qyXWz7UkPVQcLQbitq74LsOgYFqeWrakSEirZE4z6jMC593flZedube61qTLPIU77pnZ8g28cAWp7Cu99oia9R6n3STW8DByteU1jA9SY3zqryhvZZaro6A7Le7Lr+G6yjRu8BcBhd8LfhizyMNccPsnAP8BZD4701Ki1ezEk7VSRFDX0+HCD5QPhVh6x3RpP4ZTkxie16XDc
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(55112099003)(22082099003)(20052099010)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026130827099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261026121527099003)(261026135527099003)(261022075727099003)(261022115727099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(6133799003)(261009223327099003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JZHpKSF9RIF1Bh5bqaIHeHE2r73relOsyndB0Hj6sEljCPASOV5uMUKVz3oZ?=
 =?us-ascii?Q?kY/IbdqW7Q6bNxeBh1awh7hmBJHwkuPg/6uYy9diwLZscYbeUdsc4oSZRUx9?=
 =?us-ascii?Q?Bg6C529MVGUyPn3xYD5a9NZd/oAXsqY/VOXz578JR7FN6oMXR4hNKF0sNBEt?=
 =?us-ascii?Q?DleMDpJ+vHYcjslVLHJKMFCCNLxzNi/UdiSr9QX/+r2f7jFVdAFkWoo7l831?=
 =?us-ascii?Q?/YczFC6lNcooizBwe7Vo6Pl3ju+dm5YmSF/IQLd20AcWwm/5UEWJbB80Yo6d?=
 =?us-ascii?Q?yrgMi8XZgodK8UNQBRpn5q6l0JzX11o0ZFgGolRCGUU4Xm8+skwK3tmhXFIz?=
 =?us-ascii?Q?H4Rzt7+uzTULefPvlgtNaXFPot32NUVQFwQQX8uUHTvQTYOFnBrgafAcKfbK?=
 =?us-ascii?Q?/9g+UvU/o0tw/PV5wRcewcyO6M4CavKLkiSp2qe3STY/9i4V4DZNS+ZfhEyU?=
 =?us-ascii?Q?mzFObFZ8Vz8Xhb/JkEHja1+vuY+Prmidr8NRKByGFcoFHBQ7wlsY+N7zIJal?=
 =?us-ascii?Q?Aua7vOXKlXbIZXHLEon+Puz0+Q3VIrcxT/H1H8E6+JlkoCfmxXqShDNQHlqQ?=
 =?us-ascii?Q?2ePMPA5v2ds2FltEyn85S4OsZBehu6PdrM1YcjSI2LB/6RAnyIhigQmzbJYp?=
 =?us-ascii?Q?6jh+5cOPLG1g1F8Y9EF6r+Q6P+vm9DldoZYAz/ecVXJo8EGWi+FDqu5lTNqp?=
 =?us-ascii?Q?DlxeVL5eTqjfCgkM2/yo05toTpoCsqUOkj7VlCVq1dZ4LZ0JGan8a8z73rig?=
 =?us-ascii?Q?tvKT9mXMHzigxuWYWIYtVdSYAukjJUWN85zBg1FfiW+7OnnJTdJVo3KONIZ6?=
 =?us-ascii?Q?/PtD4H3pFKTe00Mt37f0RINuMJeXG5b1b66UsVSIdNvXR2PK+60xUCwp13Gm?=
 =?us-ascii?Q?tYWYKMF73ccmM8W207z203J3sUrS17dFAWu5584Yf4ZIf7Znhzd5tKg2vPgY?=
 =?us-ascii?Q?uzPkFy91duu7gG8jRMvx0NPo53PuWZLhMCoA5aeovPPg9XyqPWCbP0WHrRou?=
 =?us-ascii?Q?CoD5OdTPPc/H1Xv4qOzwFvadQr8g+erBGunOpPfq8omxILjUCTK+tdZJx39G?=
 =?us-ascii?Q?RsQmVWiArSfp6mQujVT+TzbAQ/MDw10Z+B/3/CLaIkkamrTA6bOV3TnFZIBY?=
 =?us-ascii?Q?Kcvjk1lem3sVEkq8yDpGltGPVy2xtaJV9Fzshos70OVFEWZRFkvXKofIA4OQ?=
 =?us-ascii?Q?jhvb88K0srp4D8t1OCRhAMSvWSNJbZjTr9Ug3g9lPQIsdlr28AHNgtpwu04f?=
 =?us-ascii?Q?EyJeRo1wEcqfhjik53ZYuYJxTLr/5ICfN7oVHgibQfwbzNZ/Y3lLAXPkfHNV?=
 =?us-ascii?Q?e47+N5bJzsDzKIlsGIep8R6V10b/+xQsyeMSWSFx44t/f8UDY/14loj8msHM?=
 =?us-ascii?Q?pH3JQ0Qc/xfLP9K98H9uknrA4KUBtldoV6AGSxlP+d4EN5a/sYaXR7s6AhtN?=
 =?us-ascii?Q?s8fb69Vz+mSvty9oJNxzDhbEmw56LUjDieUjMFTzqMdsuJFzsOvTGsE3A/1o?=
 =?us-ascii?Q?jf4Z+4q8u92OhpzVnE526PTMlmve1opBBRqf/2QPW4dgzrme5d6t3AogZMJo?=
 =?us-ascii?Q?afqNZnJ5CbnMZpTkz95qSmdYyVDTuvny6XXyTRpYx2cHguIS6482P05OM2n7?=
 =?us-ascii?Q?vfwXijxUg7uricPU5r19H0YtmJFlgYsDUkqrItBrTYC4ZHrsEw+IZp0rb6m7?=
 =?us-ascii?Q?jhFazuDun2NQ7fd5T71pohNCMvF8SA0vjANK2lGYDGjZwcTmJz/S9xGII8Ex?=
 =?us-ascii?Q?3vLmfpoA2xqfrYVeQDCjcrFVS+lt+dk=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ea9427c-af0c-4a92-e1be-08df59ec5cba
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:13:01.5601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmZBsXm8kPJdDYOSi9AaZzxURLyeMudZv6RZuqmdRez3sCbydcVvApx/kAExYwL3GMmo4mcSikksInlJmWJzjATXIlnUEVf6tTbU+wijDFo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7761
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:14:38 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25385
Content-Type: text/plain; charset="utf-8"

Let submit_lava.sh generate the job with scripts/lava_jobs.py and remove
the old templates and their sed, grep and envsubst based rewriting. The
lavacli image no longer needs gettext-base for envsubst.

Compared with the old script, the M-COM (x86-uefi) jobs have the same
actions. The QEMU jobs differ in these points, none of which changes
what a job tests:
- qemu-amd64: the two OVMF -drive options are at the end of the QEMU
  arguments. Their order relative to each other is unchanged.
- The software update test step runs
  'swupdate ... || lava-test-raise "Fail job"' instead of an if/else
  that raised the same error and otherwise printed "software update is
  successful!!". The initramfs-crash test replaced that echo with the
  command that corrupts the rootfs; it now has a separate test action
  for it.
- The jobs are written by yaml.safe_dump, so the quoting and the order
  of the keys differ from the templates.

A test that does not run on a target (for example
secure-boot-mismatch-keys on qemu-arm) still fails the CI job, now with
a message that names the test and the target instead of a sed error. On
x86-uefi, the old script generated a software update job for every
test; the generator writes jobs only for the tests marked also_on_flash
(swupdate, secure-boot, IEC), which are the ones CI runs there.

If the lavacli image lacks python3-jinja2 or python3-yaml, the script
fails with a hint to rebuild the image.

The base URL of the artifacts can be changed with the
CIP_LAVA_PROJECT_URL environment variable.

Rebuild the lavacli image (commit "scripts/Dockerfile.lavacli: add
Jinja2 and YAML, pin to trixie") before merging this commit.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/Dockerfile.lavacli                    |   2 +-
 scripts/submit_lava.sh                        | 227 ++----------------
 tests/templates/IEC_template.yml              |  79 ------
 tests/templates/M-COM-x86.yml                 |  54 -----
 .../secureboot_corrupt_rootfs_steps.yml       |  10 -
 tests/templates/secureboot_negative_test.yml  |  84 -------
 tests/templates/secureboot_template.yml       |  70 ------
 .../secureboot_unsigned_bootloader_steps.yml  |  10 -
 .../secureboot_unsigned_kernel_steps.yml      |  10 -
 .../templates/swupdate-test-action-M-COM.yml  |  21 --
 .../swupdate_corrupt_swu_artifact_steps.yml   |  12 -
 .../templates/swupdate_corrupt_swu_steps.yml  |   9 -
 tests/templates/swupdate_negative_test.yml    |  94 --------
 .../swupdate_reboot_without_confirm.yml       |  48 ----
 tests/templates/swupdate_same_uuid_steps.yml  |  12 -
 tests/templates/swupdate_template.yml         | 135 -----------
 16 files changed, 22 insertions(+), 855 deletions(-)
 delete mode 100644 tests/templates/IEC_template.yml
 delete mode 100644 tests/templates/M-COM-x86.yml
 delete mode 100644 tests/templates/secureboot_corrupt_rootfs_steps.yml
 delete mode 100644 tests/templates/secureboot_negative_test.yml
 delete mode 100644 tests/templates/secureboot_template.yml
 delete mode 100644 tests/templates/secureboot_unsigned_bootloader_steps.ym=
l
 delete mode 100644 tests/templates/secureboot_unsigned_kernel_steps.yml
 delete mode 100644 tests/templates/swupdate-test-action-M-COM.yml
 delete mode 100644 tests/templates/swupdate_corrupt_swu_artifact_steps.yml
 delete mode 100644 tests/templates/swupdate_corrupt_swu_steps.yml
 delete mode 100644 tests/templates/swupdate_negative_test.yml
 delete mode 100644 tests/templates/swupdate_reboot_without_confirm.yml
 delete mode 100644 tests/templates/swupdate_same_uuid_steps.yml
 delete mode 100644 tests/templates/swupdate_template.yml

diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
index 9bf03b1f..018da149 100644
--- a/scripts/Dockerfile.lavacli
+++ b/scripts/Dockerfile.lavacli
@@ -14,4 +14,4 @@ FROM debian:stable
 ARG DEBIAN_FRONTEND=3Dnoninteractive
=20
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends gettext-base python3-yaml p=
ython3-jinja2 curl xmlstarlet lavacli
+    apt-get install -y --no-install-recommends python3-yaml python3-jinja2=
 curl xmlstarlet lavacli
diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
index d36aed2e..80e4cbe8 100755
--- a/scripts/submit_lava.sh
+++ b/scripts/submit_lava.sh
@@ -10,11 +10,9 @@
 set -e
=20
 ##########################################################################=
######
-LAVA_TEMPLATES=3D"tests/templates"
 LAVA_JOBS_URL=3D"https://${CIP_LAVA_LAB_SERVER:-lava.ciplatform.org}/sched=
uler/job"
 LAVA_API_URL=3D"https://$CIP_LAVA_LAB_USER:$CIP_LAVA_LAB_TOKEN@${CIP_LAVA_=
LAB_SERVER:-lava.ciplatform.org}/api/v0.2"
 LAVACLI_ARGS=3D"--uri https://$CIP_LAVA_LAB_USER:$CIP_LAVA_LAB_TOKEN@${CIP=
_LAVA_LAB_SERVER:-lava.ciplatform.org}/RPC2"
-PROJECT_URL=3D"https://s3.eu-central-1.amazonaws.com/download2.cip-project=
.org/cip-core"
=20
 WORK_DIR=3D$(pwd)
 RESULTS_DIR=3D"$WORK_DIR/results"
@@ -26,17 +24,8 @@ RELEASE=3D$4
 COMMIT_BRANCH=3D$5
 IEC_TEST_TIMEOUT_MINUTES=3D$6
=20
-# Export to replace the timeout variable declared in IEC template
-export IEC_TEST_TIMEOUT_MINUTES
-
 if [ -z "$SUBMIT_ONLY" ]; then SUBMIT_ONLY=3Dfalse; fi
=20
-# Create a dictionary to handle image arguments based on architecture
-declare -A image_args
-image_args[qemu-amd64]=3D"-cpu Haswell,-pcid,-x2apic,-tsc-deadline,-hle,-i=
nvpcid,-rtm -machine q35,accel=3Dtcg -smp 4 -global ICH9-LPC.noreboot=3Doff=
 -device ide-hd,drive=3Ddisk -drive if=3Dpflash,format=3Draw,unit=3D0,reado=
nly=3Don,file=3D/root/keys/${RELEASE}-ovmf/OVMF_CODE_4M.secboot.fd -device =
virtio-net-pci,netdev=3Dnet -drive if=3Dpflash,format=3Draw,file=3D/root/ke=
ys/${RELEASE}-ovmf/OVMF_VARS_4M.snakeoil.fd  -global ICH9-LPC.disable_s3=3D=
1 -global isa-fdc.driveA=3D -device tpm-tis,tpmdev=3Dtpm0"
-image_args[qemu-arm64]=3D"-cpu cortex-a57 -machine virt -smp 4 -device vir=
tio-serial-device -device virtconsole,chardev=3Dcon -chardev vc,id=3Dcon -d=
evice virtio-blk-device,drive=3Ddisk -device virtio-net-device,netdev=3Dnet=
 -device tpm-tis-device,tpmdev=3Dtpm0"
-image_args[qemu-arm]=3D"-cpu cortex-a15 -machine virt -smp 2 -device virti=
o-serial-device -device virtconsole,chardev=3Dcon -chardev vc,id=3Dcon -dev=
ice virtio-blk-device,drive=3Ddisk -device virtio-net-device,netdev=3Dnet -=
device tpm-tis-device,tpmdev=3Dtpm0"
-
 set_up (){
 	job_dir=3D"$(mktemp -d)"
 }
@@ -45,193 +34,6 @@ clean_up () {
 	rm -rf "$job_dir"
 }
=20
-# This method is called only for arm64 and arm targets while building job =
definitions
-add_firmware_artifacts () {
-	sed -e "s@#Firmware#@firmware:@g" \
-	    -e "s@#Firmware_args#@image_arg: '-bios {firmware}'@g" \
-	    -e "s@#Firmware_url#@url: ${PROJECT_URL}/${COMMIT_BRANCH}/${2}/firmwa=
re.bin@g" \
-	    -i "$1"
-}
-
-# This method creates LAVA job definitions for QEMU amd64, arm64 and armhf
-# The created job definitions test SWUpdate, Secureboot and IEC layer
-create_job_qemu () {
-	if [ "$1" =3D "IEC" ]; then
-		cp $LAVA_TEMPLATES/IEC_template.yml "${job_dir}/${1}_${2}.yml"
-
-	elif [ "$1" =3D "swupdate" ]; then
-		cp $LAVA_TEMPLATES/swupdate_template.yml "${job_dir}/${1}_${2}.yml"
-		sed -i "s@#updatestate#@2@g" "${job_dir}"/*.yml
-
-	elif [ "$1" =3D "kernel-panic" ] || [ "$1" =3D "initramfs-crash" ]; then
-		cp $LAVA_TEMPLATES/swupdate_template.yml "${job_dir}/${1}.yml"
-		sed -e "s@software update testing@${1}_rollback_testing@g" \
-		    -e "s@#updatestate#@3@g" -e "s@) =3D 2@) =3D 3@g" \
-		    -i "${job_dir}"/*.yml
-		if [ "$1" =3D "kernel-panic" ]; then
-			sed -e "s@kernel: C:BOOT1:linux.efi@Kernel panic - not syncing: sysrq t=
riggered crash@g" \
-			    -e "s@\.swu@-broken.swu@" \
-			    -i "${job_dir}"/*.yml
-		else
-			sed -e "s@kernel: C:BOOT1:linux.efi@Can't open verity rootfs - continui=
ng will lead to a broken trust chain!@g" \
-			    -e "s@echo software update is successful!!@dd if=3D/dev/urandom of=
=3D/dev/sda5 bs=3D512 count=3D1@g" \
-			    -i "${job_dir}"/*.yml
-		fi
-	elif [ "$1" =3D "secure-boot-unsigned-kernel" ]; then
-		cp $LAVA_TEMPLATES/secureboot_negative_test.yml "${job_dir}/${1}_unsigne=
d_kernel_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#POSTPROCESS_STEPS#/ {' -e 'r secureboot_unsigned_kernel_steps.=
yml' -e 'd' -e '}' -i "${job_dir}/${1}_unsigned_kernel_${2}.yml"
-		cd -
-		if [ "$2" =3D "qemu-amd64" ]; then
-			sed -e "s@#END_MONITOR#@Access Denied@g" \
-			    -e "s@#START_MONITOR#@Cannot load specified kernel image@g" \
-			    -e "s@#ARTIFACT#@linux@g" \
-			    -i "${job_dir}/${1}_unsigned_kernel_${2}.yml"
-		fi
-
-		if [ "$2" =3D "qemu-arm64" ] || [ "$2" =3D "qemu-arm" ]; then
-			sed -e "s@sda@vda@g" \
-			    -e "s@#END_MONITOR#@Application failed@g" \
-			    -e "s@#START_MONITOR#@Image not authenticated@g" \
-			    -e "s@#ARTIFACT#@linux@g" \
-			    -i "${job_dir}/${1}_unsigned_kernel_${2}.yml"
-		fi
-	elif [ "$1" =3D "secure-boot-unsigned-bootloader" ]; then
-		cp $LAVA_TEMPLATES/secureboot_negative_test.yml "${job_dir}/${1}_unsigne=
d_bootloader_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#POSTPROCESS_STEPS#/ {' -e 'r secureboot_unsigned_bootloader_st=
eps.yml' -e 'd' -e '}' -i "${job_dir}/${1}_unsigned_bootloader_${2}.yml"
-		cd -
-
-		if [ "$2" =3D "qemu-amd64" ]; then
-			sed -e "s@#END_MONITOR#@BdsDxe: failed to load Boot@g" \
-			    -e "s@#START_MONITOR#@Access Denied@g" \
-			    -e "s@#ARTIFACT#@bootloader@g" \
-			    -i "${job_dir}/${1}_unsigned_bootloader_${2}.yml"
-		fi
-
-		if [ "$2" =3D "qemu-arm64" ] || [ "$2" =3D "qemu-arm" ]; then
-			sed -e "s@sda@vda@g" \
-			    -e "s@#END_MONITOR#@EFI Boot failed!@g" \
-			    -e "s@#START_MONITOR#@Image not authenticated@g" \
-			    -e "s@#ARTIFACT#@bootloader@g" \
-			    -i "${job_dir}/${1}_unsigned_bootloader_${2}.yml"
-		fi
-
-		if [ "$2" =3D "qemu-arm64" ]; then
-			sed -i "s@bootx64.efi@bootaa64.efi@g" "${job_dir}/${1}_unsigned_bootloa=
der_${2}.yml"
-		fi
-		if [ "$2" =3D "qemu-arm" ]; then
-			sed -i "s@bootx64.efi@bootarm.efi@g" "${job_dir}/${1}_unsigned_bootload=
er_${2}.yml"
-		fi
-	elif [ "$1" =3D "secure-boot-corrupt-rootfs" ]; then
-		cp $LAVA_TEMPLATES/secureboot_negative_test.yml "${job_dir}/${1}_corrupt=
_rootfs_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#POSTPROCESS_STEPS#/ {' -e 'r secureboot_corrupt_rootfs_steps.y=
ml' -e 'd' -e '}' -i "${job_dir}/${1}_corrupt_rootfs_${2}.yml"
-		cd -
-
-		sed -e "s@#END_MONITOR#@reboot: Restarting system with command 'dm-verit=
y device corrupted'@g" \
-		    -e "s@#START_MONITOR#@EFI stub: UEFI Secure Boot is enabled.@g" \
-		    -e "s@#ARTIFACT#@rootfs@g" \
-		    -i "${job_dir}/${1}_corrupt_rootfs_${2}.yml"
-
-		if [ "$2" =3D "qemu-arm64" ]; then
-			sed -i "s@bootx64.efi@bootaa64.efi@g" "${job_dir}/${1}_corrupt_rootfs_$=
{2}.yml"
-		fi
-		if [ "$2" =3D "qemu-arm" ]; then
-			sed -i "s@bootx64.efi@bootarm.efi@g" "${job_dir}/${1}_corrupt_rootfs_${=
2}.yml"
-		fi
-	elif [ "$1" =3D "secure-boot-mismatch-keys" ]; then
-		if [ "$2" =3D "qemu-amd64" ]; then
-			cp $LAVA_TEMPLATES/secureboot_negative_test.yml "${job_dir}/${1}_mismat=
ch_keys_${2}.yml"
-
-			sed -e "s@#END_MONITOR#@BdsDxe: failed to load Boot@g" \
-			    -e "s@#START_MONITOR#@Access Denied@g" \
-			    -e "s@#ARTIFACT#@keys@g" \
-			    -e "s@#POSTPROCESS_STEPS#@- echo 'no postprocess steps'@g" \
-			    -i "${job_dir}/${1}_mismatch_keys_${2}.yml"
-		fi
-	elif [ "$1" =3D "swupdate-corrupt-swu" ]; then
-		cp $LAVA_TEMPLATES/swupdate_negative_test.yml "${job_dir}/${1}_corrupt_s=
wu_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#TEST_BLOCK_STEPS#/ {' -e 'r swupdate_corrupt_swu_steps.yml' -e=
 'd' -e '}' -i "${job_dir}/${1}_corrupt_swu_${2}.yml"
-		cd -
-	elif [ "$1" =3D "swupdate-corrupt-swu-artifact" ]; then
-		cp $LAVA_TEMPLATES/swupdate_negative_test.yml "${job_dir}/${1}_corrupt_s=
wu_artifact_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#TEST_BLOCK_STEPS#/ {' -e 'r swupdate_corrupt_swu_artifact_step=
s.yml' -e 'd' -e '}' -i "${job_dir}/${1}_corrupt_swu_artifact_${2}.yml"
-		cd -
-	elif [ "$1" =3D "swupdate-reboot-without-confirm" ]; then
-		cp $LAVA_TEMPLATES/swupdate_template.yml "${job_dir}/${1}_reboot_without=
_confirm_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#REBOOT_WITHOUT_CONFIRM_STEPS#/ {' -e 'r swupdate_reboot_withou=
t_confirm.yml' -e 'd' -e '}' -i "${job_dir}/${1}_reboot_without_confirm_${2=
}.yml"
-		cd -
-		sed -i "s@bg_setenv -c@echo No update confirm@g" "${job_dir}/${1}_reboot=
_without_confirm_${2}.yml"
-	elif [ "$1" =3D "swupdate-apply-same-image-swu" ]; then
-		cp $LAVA_TEMPLATES/swupdate_negative_test.yml "${job_dir}/${1}_same_uuid=
_${2}.yml"
-		cd $LAVA_TEMPLATES
-		sed -e '/#TEST_BLOCK_STEPS#/ {' -e 'r swupdate_same_uuid_steps.yml' -e '=
d' -e '}' -i "${job_dir}/${1}_same_uuid_${2}.yml"
-		cd -
-	else
-		cp $LAVA_TEMPLATES/secureboot_template.yml "${job_dir}/${1}_${2}.yml"
-	fi
-
-	if [ "$2" !=3D "qemu-amd64" ]; then
-		add_firmware_artifacts "${job_dir}"/*.yml "$2"
-	fi
-
-	sed -e "s@#branch#@${COMMIT_BRANCH}@g" \
-	    -e "s@#distribution#@${RELEASE}@g" \
-	    -e "s@#project_url#@${PROJECT_URL}@g" \
-	    -e "s@#architecture#@${2}@g" \
-	    -e "s@#imageargs#@${image_args[$2]}@g" \
-	    -i "${job_dir}"/*.yml
-
-	if [ "$1" =3D "secure-boot-mismatch-keys" ]; then
-		if [ "${RELEASE}" =3D "trixie" ]; then
-			KEYS_DISTRO=3Dbookworm
-		else
-			KEYS_DISTRO=3Dtrixie
-		fi
-		sed -i "s@${RELEASE}-ovmf@${KEYS_DISTRO}-ovmf@g" "${job_dir}/${1}_mismat=
ch_keys_${2}.yml"
-	fi
-
-	# Target is received from gitlab job in form of qemu-"architecture"
-	# In the template context field needs only architecture excepting the dev=
ice type
-	local arch
-	arch=3D$(echo "$2" | cut -d '-' -f 2)
-	sed -i "s@#context-architecture#@${arch}@g" "${job_dir}"/*.yml
-}
-
-# This method creates LAVA job definitions for M-COM-x86
-# The created job definitions test SWUpdate, Secureboot and IEC layer
-create_job_mcom () {
-	cp $LAVA_TEMPLATES/M-COM-x86.yml "${job_dir}/${1}_${2}.yml"
-	if [ "$1" =3D "IEC" ]; then
-		grep -A 9 "# TEST_BLOCK" "$LAVA_TEMPLATES/$1_template.yml" >> "${job_dir=
}/${1}_${2}.yml"
-	elif [ "$1" =3D "secure-boot" ]; then
-		grep -A 1 "parameters" "$LAVA_TEMPLATES/secureboot_template.yml" >> "${j=
ob_dir}/${1}_${2}.yml"
-	else
-		# swupdate -d option does not work on M-COM, so .swu file is deployed to=
 downloads
-		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_de=
ploy_download.yml"
-		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupd=
ate_deploy_download.yml"
-		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_di=
r}/${1}_${2}.yml"
-
-		# Remove the deploy to download yml file once it is placed in the job de=
finition
-		rm "${job_dir}/swupdate_deploy_download.yml"
-
-		# swupdate test action on M-COM is different from the test block used in=
 QEMU
-		cat $LAVA_TEMPLATES/swupdate-test-action-M-COM.yml | tee -a "${job_dir}/=
${1}_${2}.yml" > /dev/null
-		grep -A 14 "# BOOT BLOCK" "$LAVA_TEMPLATES/M-COM-x86.yml" >> "${job_dir}=
/${1}_${2}.yml"
-		grep -A 16 "# TEST BLOCK 2" "$LAVA_TEMPLATES/$1_template.yml" >> "${job_=
dir}/${1}_${2}.yml"
-		sed -i -e "s@#updatestate#@2@g" -e "s@overlay-1.1.1.4@overlay-2.1.1.4@g"=
 "${job_dir}/${1}_${2}.yml"
-	fi
-	sed -e "s@#test_function#@${1}@g" \
-	    -e "s@#branch#@${COMMIT_BRANCH}@g" \
-	    -e "s@#distribution#@${RELEASE}@g" \
-	    -e "s@#project_url#@${PROJECT_URL}@g" \
-	    -i "${job_dir}/${1}_${2}.yml"
-}
-
 # $1: Job definition file
 submit_job() {
         # First check if respective device is online
@@ -329,17 +131,30 @@ get_junit_test_results () {
=20
 set_up
=20
-if [[ $TARGET =3D~ "qemu" ]]; then
-	create_job_qemu "$TEST" "$TARGET"
-elif [[ $TARGET =3D~ "x86-uefi" ]]; then
-	create_job_mcom "$TEST" "$TARGET"
-else
-	echo "Invalid target"
+SCRIPT_DIR=3D"$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+if ! python3 -c 'import jinja2, yaml'; then
+	echo "The lavacli image lacks python3-jinja2 or python3-yaml," \
+	     "rebuild it with the lavacli-container job"
+	clean_up
+	exit 1
+fi
+rc=3D0
+python3 "$SCRIPT_DIR/lava_jobs.py" --test "$TEST" --target "$TARGET" \
+	--release "$RELEASE" --branch "$COMMIT_BRANCH" \
+	--iec-timeout "$IEC_TEST_TIMEOUT_MINUTES" --out "$job_dir" || rc=3D$?
+if [ "$rc" -eq 3 ]; then
+	echo "$TEST does not run on $TARGET, remove the job from the CI configura=
tion"
+fi
+if [ "$rc" -ne 0 ]; then
+	clean_up
 	exit 1
 fi
=20
-# Only replace the IEC_TEST_TIMEOUT_MINUTES variable in template files
-envsubst '$IEC_TEST_TIMEOUT_MINUTES' < ${job_dir}/*.yml > template.tmp && =
mv template.tmp ${job_dir}/*.yml
+if ! compgen -G "${job_dir}/*.yml" > /dev/null; then
+	echo "No job definition generated for $TEST on $TARGET"
+	clean_up
+	exit 1
+fi
=20
 if ! validate_job; then
 	clean_up
diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_templat=
e.yml
deleted file mode 100644
index bf7279e1..00000000
--- a/tests/templates/IEC_template.yml
+++ /dev/null
@@ -1,79 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-device_type: qemu
-job_name: #architecture# IEC layer testing
-timeouts:
-  job:
-    minutes: 50
-  action:
-   minutes: 40
-  actions:
-    power-off:
-      seconds: 60
-priority: medium
-tags:
-- swtpm-jobs
-visibility: public
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION BLOCK
-actions:
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 20
-
-# DEPLOY BLOCK
-- deploy:
-    timeout:
-      minutes: 30
-    to: tmpfs
-    images:
-      system:
-        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
-                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
-                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
-        compression: zstd
-
-      #Firmware#
-        #Firmware_args#
-        #Firmware_url#
-
-# BOOT BLOCK
-- boot:
-    timeout:
-      minutes: 25
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-
-# TEST_BLOCK
-- test:
-     timeout:
-       minutes: ${IEC_TEST_TIMEOUT_MINUTES}
-     definitions:
-     - repository: https://gitlab.com/cip-project/cip-testing/cip-security=
-tests.git
-       from: git
-       revision: 88134a939f06c456d4978db9c050f9afc74c5d3b
-       path: iec-security-tests/Singlenode-TestDefinition.yaml
-       name: Security-Testcases
-
-context:
-  arch: #context-architecture#
-  guestfs_interface: virtio
-  lava_test_results_dir: '/home/lava-%s'
diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
deleted file mode 100644
index 01adee94..00000000
--- a/tests/templates/M-COM-x86.yml
+++ /dev/null
@@ -1,54 +0,0 @@
-# Copyright (c) 2025, Siemens AG, Quirin Gylstorff <quirin.gylstorff@sieme=
ns.com>
-# SPDX-License-Identifier:      AGPL-3.0-only
-# This program is free software: you can redistribute it and/or modify it =
under the terms of the GNU Affero General Public License as published by th=
e Free Software Foundation, version 3.
-# This program is distributed in the hope that it will be useful, but WITH=
OUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or F=
ITNESS FOR A PARTICULAR PURPOSE.
-job_name: mtda-mcom-#test_function#
-device_type: mcom-mtda
-timeouts:
-  job:
-    minutes: 180
-  action:
-    minutes: 95
-  connection:
-    minutes: 25
-priority: medium
-visibility: public
-context:
-  lava_test_results_dir: /home/lava/%s
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION_BLOCK
-actions:
-- deploy:
-    timeout:
-      minutes: 60
-    to: flasher
-    images:
-      image:
-        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-c=
ore-#distribution#-x86-uefi.wic.zst
-
-# BOOT BLOCK
-- boot:
-    method: minimal
-    timeout:
-      minutes: 45
-    reset: true
-    failure_retry: 1
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-    transfer_overlay:
-      transfer_method: http
-      download_command: "curl -H 'Connection: close' -v --trace-time --out=
put overlay-1.1.1.4.tar.gz"
-      unpack_command: rm -rf /home/lava; mkdir /home/lava; tar -C /home/la=
va/ -xf
diff --git a/tests/templates/secureboot_corrupt_rootfs_steps.yml b/tests/te=
mplates/secureboot_corrupt_rootfs_steps.yml
deleted file mode 100644
index bee40cde..00000000
--- a/tests/templates/secureboot_corrupt_rootfs_steps.yml
+++ /dev/null
@@ -1,10 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-          - "apt-get update"
-          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y fdisk"
-          - "rootfs_start_sector=3D$(fdisk -l -o Name,Start cip-core-image=
-security-cip-core-#distribution#-#architecture#.wic | awk -v name=3Dsystem=
a '$0 ~ name {print $2}')"
-          - "rootfs_start=3D$((${rootfs_start_sector} * 512))"
-          # The value 96 is squashfs superblock header size, so skip heade=
r and corrupt the data after that.
-          - "offset=3D$((${rootfs_start} + 96))"
-          - "dd if=3D/dev/zero of=3Dcip-core-image-security-cip-core-#dist=
ribution#-#architecture#.wic bs=3D1 seek=3D${offset} count=3D8 conv=3Dnotru=
nc"
diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates=
/secureboot_negative_test.yml
deleted file mode 100644
index 0814b868..00000000
--- a/tests/templates/secureboot_negative_test.yml
+++ /dev/null
@@ -1,84 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-device_type: qemu
-job_name: #architecture# secure boot testing
-timeouts:
-  job:
-    minutes: 50
-  action:
-   minutes: 40
-  actions:
-    power-off:
-      seconds: 60
-priority: medium
-tags:
-- swtpm-jobs
-visibility: public
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION BLOCK
-actions:
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 20
-
-# DEPLOY BLOCK
-- deploy:
-    to: downloads
-    timeout:
-      minutes: 30
-    images:
-      system:
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
-        compression: zstd
-    postprocess:
-      docker:
-        image: debian:bookworm
-        steps:
-        #POSTPROCESS_STEPS#
-    timeout:
-      minutes: 30
-    to: downloads
-
-- deploy:
-    timeout:
-      minutes: 30
-    to: tmpfs
-    images:
-      system:
-        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
-                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
-                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: downloads://cip-core-image-security-cip-core-#distribution#-#=
architecture#.wic
-
-      #Firmware#
-        #Firmware_args#
-        #Firmware_url#
-
-# BOOT BLOCK
-- boot:
-    timeout:
-      minutes: 25
-    method: qemu
-    media: tmpfs
-- test:
-    monitors:
-    - end: "#END_MONITOR#"
-      name: corrupted-#ARTIFACT#-image
-      pattern: _unused_
-      start: "#START_MONITOR#"
-    timeout:
-      minutes: 25
-
-context:
-  arch: #context-architecture#
-  guestfs_interface: virtio
-  lava_test_results_dir: '/home/lava-%s'
diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secu=
reboot_template.yml
deleted file mode 100644
index 2a150b8f..00000000
--- a/tests/templates/secureboot_template.yml
+++ /dev/null
@@ -1,70 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-device_type: qemu
-job_name: #architecture# secure boot testing
-timeouts:
-  job:
-    minutes: 50
-  action:
-   minutes: 40
-  actions:
-    power-off:
-      seconds: 60
-priority: medium
-tags:
-- swtpm-jobs
-visibility: public
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION BLOCK
-actions:
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 20
-
-# DEPLOY BLOCK
-- deploy:
-    timeout:
-      minutes: 30
-    to: tmpfs
-    images:
-      system:
-        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
-                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
-                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
-        compression: zstd
-
-      #Firmware#
-        #Firmware_args#
-        #Firmware_url#
-
-# BOOT BLOCK
-- boot:
-    timeout:
-      minutes: 25
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-    parameters:
-      kernel-start-message: "EFI stub: UEFI Secure Boot is enabled."
-
-context:
-  arch: #context-architecture#
-  guestfs_interface: virtio
-  lava_test_results_dir: '/home/lava-%s'
diff --git a/tests/templates/secureboot_unsigned_bootloader_steps.yml b/tes=
ts/templates/secureboot_unsigned_bootloader_steps.yml
deleted file mode 100644
index a7897cb5..00000000
--- a/tests/templates/secureboot_unsigned_bootloader_steps.yml
+++ /dev/null
@@ -1,10 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-          - "apt-get update"
-          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish=
 sbsigntool"
-          - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda1 / : copy-out /EFI/BOOT/bootx64.=
efi ."
-          - "sbverify --list bootx64.efi"
-          - "sbattach --remove bootx64.efi"
-          - "sbverify --list bootx64.efi"
-          - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda1 / : copy-in bootx64.efi /EFI/BO=
OT/"
diff --git a/tests/templates/secureboot_unsigned_kernel_steps.yml b/tests/t=
emplates/secureboot_unsigned_kernel_steps.yml
deleted file mode 100644
index ebc02b1f..00000000
--- a/tests/templates/secureboot_unsigned_kernel_steps.yml
+++ /dev/null
@@ -1,10 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-          - "apt-get update"
-          - "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish=
 sbsigntool"
-          - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda2 / : copy-out /linux.efi ."
-          - "sbverify --list linux.efi"
-          - "sbattach --remove linux.efi"
-          - "sbverify --list linux.efi"
-          - "guestfish add cip-core-image-security-cip-core-#distribution#=
-#architecture#.wic : run : mount /dev/sda2 / : copy-in linux.efi /"
diff --git a/tests/templates/swupdate-test-action-M-COM.yml b/tests/templat=
es/swupdate-test-action-M-COM.yml
deleted file mode 100644
index f86c4faa..00000000
--- a/tests/templates/swupdate-test-action-M-COM.yml
+++ /dev/null
@@ -1,21 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-# TEST BLOCK 1
-# Fail the job if software update application failed
-- test:
-    timeout:
-      minutes: 15
-    definitions:
-    - repository:
-        metadata:
-          format: Lava-Test Test Definition 1.0
-          name: sample-test
-          description: "Test software update"
-        run:
-          steps:
-            - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-x86-u=
efi.swu --output test.swu
-            - if swupdate -l 5 -i test.swu; then echo software update is s=
uccessful!!; else lava-test-raise "Fail job"; fi
-      from: inline
-      name: sample-test-1
-      path: inline/sample-test.yaml
diff --git a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml b/test=
s/templates/swupdate_corrupt_swu_artifact_steps.yml
deleted file mode 100644
index 9a3893d7..00000000
--- a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
+++ /dev/null
@@ -1,12 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-            - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#arch=
itecture#.swu --output /root/cip-core-image-security-cip-core-#distribution=
#-#architecture#.swu
-            - mkdir -p swu
-            - cpio -ivd --directory=3D/root/swu < /root/cip-core-image-sec=
urity-cip-core-#distribution#-#architecture#.swu
-            - dd if=3D/dev/zero of=3D/root/swu/cip-core-image-security-cip=
-core-#distribution#-#architecture#.delta_update bs=3D1 count=3D256
-            - cd /root/swu
-            - for file in sw-description sw-description.sig cip-core-image=
-security-cip-core-#distribution#-#architecture#.delta_update; do echo "${f=
ile}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip=
-core-#distribution#-#architecture#.swu
-            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribut=
ion#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
-            - cat /root/swupdate.txt
-            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; =
then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-=
test-case corrupt-swu-artifact-rejected --result fail; fi
diff --git a/tests/templates/swupdate_corrupt_swu_steps.yml b/tests/templat=
es/swupdate_corrupt_swu_steps.yml
deleted file mode 100644
index 66321b0b..00000000
--- a/tests/templates/swupdate_corrupt_swu_steps.yml
+++ /dev/null
@@ -1,9 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-            - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#arch=
itecture#.swu --output /root/cip-core-image-security-cip-core-#distribution=
#-#architecture#.swu
-            - mkdir -p swu
-            - dd if=3D/dev/zero of=3D/root/cip-core-image-security-cip-cor=
e-#distribution#-#architecture#.swu bs=3D1M count=3D5
-            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
-            - cat /root/swupdate.txt
-            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/s=
wupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else l=
ava-test-case corrupt-swu-rejected --result fail; fi
diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/s=
wupdate_negative_test.yml
deleted file mode 100644
index 950368f1..00000000
--- a/tests/templates/swupdate_negative_test.yml
+++ /dev/null
@@ -1,94 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-device_type: qemu
-job_name: #architecture# software update testing
-timeouts:
-  job:
-    minutes: 50
-  action:
-   minutes: 40
-  actions:
-    power-off:
-      seconds: 60
-tags:
-- swtpm-jobs
-priority: medium
-visibility: public
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION BLOCK
-actions:
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 20
-
-# DEPLOY BLOCK
-- deploy:
-    timeout:
-      minutes: 10
-    to: downloads
-    images:
-      image:
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.swu
-
-- deploy:
-    timeout:
-      minutes: 30
-    to: tmpfs
-    images:
-      system:
-        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
-                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
-                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
-        compression: zstd
-
-      #Firmware#
-        #Firmware_args#
-        #Firmware_url#
-
-# BOOT BLOCK
-- boot:
-    timeout:
-      minutes: 25
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-
-# TEST_BLOCK
-# Fail the job if software update application error is not as expected
-- test:
-    timeout:
-      minutes: 25
-    definitions:
-    - repository:
-        metadata:
-          format: Lava-Test Test Definition 1.0
-          name: sample-test
-          description: "Test software update by modifying the files"
-        run:
-          steps:
-            #TEST_BLOCK_STEPS#
-      from: inline
-      name: sample-test-1
-      path: inline/sample-test.yaml
-
-context:
-  arch: #context-architecture#
-  guestfs_interface: virtio
-  lava_test_results_dir: '/home/lava-%s'
diff --git a/tests/templates/swupdate_reboot_without_confirm.yml b/tests/te=
mplates/swupdate_reboot_without_confirm.yml
deleted file mode 100644
index d63e8833..00000000
--- a/tests/templates/swupdate_reboot_without_confirm.yml
+++ /dev/null
@@ -1,48 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-# qemu-swtpm.sock will be gone after soft reboot.
-# So the swtpm socket need to be started again for proper reboot
-# To start the swtpm daemon, first the existing one should be killed
-- command:
-    name: manual_kill
-    timeout:
-          minutes: 1
-# Start the swtpm daemon
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 1
-
-- boot:
-    timeout:
-      minutes: 5
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-    parameters:
-       kernel-start-message: "kernel: C:BOOT0:linux.efi"
-
-# Fail the job if ustate is not 3 (failed) after reboot
-- test:
-    timeout:
-      minutes: 5
-    definitions:
-    - repository:
-        metadata:
-          format: Lava-Test Test Definition 1.0
-          name: sample-test
-          description: "check boot loader environment variables"
-        run:
-          steps:
-            - if [ $(bg_printenv | grep ustate | awk 'FNR =3D=3D 2{print $=
2}') =3D 3 ]; then echo ustate status failed; else lava-test-raise "Fail jo=
b"; fi
-      from: inline
-      name: sample-test-3
-      path: inline/sample-test.yaml
diff --git a/tests/templates/swupdate_same_uuid_steps.yml b/tests/templates=
/swupdate_same_uuid_steps.yml
deleted file mode 100644
index 248c8606..00000000
--- a/tests/templates/swupdate_same_uuid_steps.yml
+++ /dev/null
@@ -1,12 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-            - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#arch=
itecture#.swu --output /root/cip-core-image-security-cip-core-#distribution=
#-#architecture#.swu
-            - mkdir -p swu
-            - cpio -ivd --directory=3D/root/swu < /root/cip-core-image-sec=
urity-cip-core-#distribution#-#architecture#.swu
-            - current_uuid=3D$( cat /etc/os-release | grep IMAGE_UUID=3D |=
 cut -d'"' -f 2)
-            - swu_uuid=3D$(cat /root/swu/sw-description | grep IMAGE_UUID =
| cut -d'=3D' -f3 | cut -c 1-36)
-            - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
-            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#dis=
tribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
-            - cat /root/swupdate.txt
-            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; =
then lava-test-case same-uuid-update-rejected --result pass; else lava-test=
-case same-uuid-update-rejected --result fail; fi
diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupda=
te_template.yml
deleted file mode 100644
index cd1c98cb..00000000
--- a/tests/templates/swupdate_template.yml
+++ /dev/null
@@ -1,135 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-device_type: qemu
-job_name: #architecture# software update testing
-timeouts:
-  job:
-    minutes: 50
-  action:
-   minutes: 40
-  actions:
-    power-off:
-      seconds: 60
-tags:
-- swtpm-jobs
-priority: medium
-visibility: public
-notify:
-  criteria:
-    status: finished
-  recipients:
-  - to:
-     method: email
-     email: cip-testing-results@lists.cip-project.org
-
-# ACTION BLOCK
-actions:
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 20
-
-# DEPLOY BLOCK
-- deploy:
-    timeout:
-      minutes: 30
-    to: tmpfs
-    images:
-      system:
-        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
-                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
-                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm #imageargs=
#'
-        url: #project_url#/#branch#/#architecture#/cip-core-image-security=
-cip-core-#distribution#-#architecture#.wic.zst
-        compression: zstd
-
-      #Firmware#
-        #Firmware_args#
-        #Firmware_url#
-
-# BOOT BLOCK
-- boot:
-    timeout:
-      minutes: 25
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-
-# TEST_BLOCK 1
-# Fail the job if software update application failed
-- test:
-    timeout:
-      minutes: 15
-    definitions:
-    - repository:
-        metadata:
-          format: Lava-Test Test Definition 1.0
-          name: sample-test
-          description: "Test software update"
-        run:
-          steps:
-            - if swupdate -l 5 -d "-u #project_url#/#branch#/#architecture=
#/cip-core-image-security-cip-core-#distribution#-#architecture#.swu"; then=
 echo software update is successful!!; else lava-test-raise "Fail job"; fi
-      from: inline
-      name: sample-test-1
-      path: inline/sample-test.yaml
-
-# qemu-swtpm.sock will be gone after soft reboot.
-# So the swtpm socket need to be started again for proper reboot
-# To start the swtpm daemon, first the existing one should be killed
-- command:
-    name: manual_kill
-    timeout:
-          minutes: 1
-# Start the swtpm daemon
-- command:
-    name: start_tpm
-    timeout:
-          minutes: 1
-
-- boot:
-    timeout:
-      minutes: 5
-    method: qemu
-    media: tmpfs
-    prompts: ["root@demo:~#"]
-    auto_login:
-      login_prompt: "demo login:"
-      username: "root"
-      password_prompt: "Password:"
-      password: "CIPsecurity@123"
-      login_commands:
-        - if mountpoint /home; then mount -o remount,exec /home; else moun=
t -o remount,exec /var; fi
-    parameters:
-       kernel-start-message: "kernel: C:BOOT1:linux.efi"
-
-# TEST BLOCK 2
-# Fail the job if ustate is not #updatestate# after reboot
-- test:
-    timeout:
-      minutes: 5
-    definitions:
-    - repository:
-        metadata:
-          format: Lava-Test Test Definition 1.0
-          name: sample-test
-          description: "check boot loader environment variables"
-        run:
-          steps:
-            - if [ $(bg_printenv | grep ustate | awk 'FNR =3D=3D 2{print $=
2}') =3D 2 ]; then bg_setenv -c; else lava-test-raise "Fail job"; fi
-      from: inline
-      name: sample-test-2
-      path: inline/sample-test.yaml
-
-#REBOOT_WITHOUT_CONFIRM_STEPS#
-
-context:
-  arch: #context-architecture#
-  guestfs_interface: virtio
-  lava_test_results_dir: '/home/lava-%s'
--=20
2.56.0

