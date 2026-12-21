Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.19])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52383.1797867288168811939
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=qjwzpb5V;
 spf=pass (domain: siemens.com, ip: 40.107.162.19, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaViAeUIHes+XkHZWoixrdLRZZv3d6Kb4X8OkX0TV3rY4+KQzTXjWb8SMYxBEGjJHkHmgtH3/v+TKW3Rc11R3XQh9n5brXT7YlbokJsFEG09pGi0xwfqXrVUZNSf+LLCUJ2Gp4s8wwoe0Y3IfhCzhBq6rwulW/BkF68XlaiHI2h0tg/HXJvEM/8MBGVuDpABzZymrlXcd+i44szG/a6v74YW2ipuNBXuAOyzYyZbeEivy1xdq1WpKuLdeL4S6e2EYWzVLTstKXMpVV1g7ZPJzArBk1yiXhh+Qf1JPWMQhYyI/w7f9VZ2pUvJLoFl1/edG9WJdcNxeqKSoZxQ/EjRbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YWKFs/GQbNp93fhnar2TU7unuH3+L77czqGyXgd0r1k=;
 b=xHeFDr6P3BsqJr6Kn4/FFT3gcfS7JQlEpRMlb1GLX//uLjcT4WLAuRhNBcJiy9k1/iJDe5MrXH7f9EnTNxPo6i7MPyMPCX17OGsF00p12M8thhoFQwWnQIRG0uPIw9ghshWGAqeZUDNvTeSrLXQlvs/9DKwcni/mn6VwaxmwPomDUz86hw31Kk8tBY/73pctENcGOGGcAq8HPSRhfE+EBLiJniukMp1rI8mQNVWsfKnfIZmzsN298Tyf/fv4aVuJFD7wsjcZ019Pp4KHS3y+nHqq8CBzI00TS9LlpYSXNCGwPxHnCETnjGbcXOVC7a+zMSiwhjIymLP9YG+fHaTETQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YWKFs/GQbNp93fhnar2TU7unuH3+L77czqGyXgd0r1k=;
 b=qjwzpb5VboL2ChK5iSA014PKN3sD1atZo2wc69rLUG+MdoTD37B9+WwFDeVF3rWlGpDxUJdbDND7SGA/KOmsj65S+UtK1P8390U4c5hvFu9bmU51+lpFJ1kfzhfWFXZwLiTKXa9A9Qu77PHfI3BPhkQ4DC+B8l5olTv9ql6u1JjXJF950ys4qwKO35Huy5nGLbGQKpp4VMANbfdMq3b9DF6FtthyOcBAcP42d0D+URqI+d+L3+/vPK6nJ8j72R4KHQGfFCQi7GYWqmEjjOchUGaJ2LHxKPjhETlVmsp4csXz0q0yr1XGmyoaJ5zJMwqbStpZhTjnt0gLj1UTXX6uyw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS1PR10MB5675.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:43 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:43 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 6/7] scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
Date: Mon, 21 Dec 2026 16:34:30 +0100
Message-ID: <20261221153431.905532-7-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS1PR10MB5675:EE_
X-MS-PublicTrafficType: Email
client-request-id: 19193e67-f3f0-46b8-b3fb-e1c5bbb968d9
request-id: 136a5b08-a393-4637-4cba-08df5f77ee86
X-MS-Office365-Filtering-Correlation-Id: 136a5b08-a393-4637-4cba-08df5f77ee86
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|5023799004|6133799003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|3023799007|18002099003|22082099003|55112099003|20052099010|261021135927099003|261026135527099003|261022075727099003|261021123027099003|261028144727099003|261022113327099003|261022105027099003|261026140227099003|261021133027099003|261021130227099003|261026130827099003|261026121527099003|261022115727099003|261021121427099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: rDNnxlPUsgGPAcpJxXC06712NoKT/TwCniwTn38m4ekAuShKwPSS4Ke3RPOQauzNYukD2TUJ7x5i8uTYKsfsOsdfrFxecmyEZueOA5obYoDoYbxGTGZF9iCsC9BE5sPj/VXGAPkTwqq3+NLkBwtwB4kPphPvArBwSNZyvaS/YRS2dxDK7MKIMpeBWC55dLaDBC83ZMbZz0AMHJVwiozcGIBGOMvjDgR2vobOqYXYMOk/18S/zfa42EvYEkFRqjQjhZj4Ra6uVsVVCmpLl+31YM2/FmBfevFk/5W0F2+glX+oiLUpSQ13Lh9c+wvCvv4j1K8kiW6IMlVPYEHLTQa4MTpIoMYTSI/mxzWWgp7YgtOGThwxiuHtDe8vT2mBdMJorcBU0mXOUoXDqZtcSG3v4R9pssVTBb6+4W7zsS88qbUCCBpqdWf4tm0g/Bm4Pjh0ljMh/Bu+kwxJRaerlpx1U0FNHtNGsWAkN27/2jP5EEMylnlCmJlLxjlX6U/iF7rS5oMM96bMdyWizt0GxKikx14vlbHZOrA/HSROiIAbOy3390xQYnbiKoI4RMcNE0hooX5sR85rJm/2g1j7+mPy0Lb09FamCRuiDo+2m7VcqO1jACBClYoPku9lNQcxycKu
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(3023799007)(18002099003)(22082099003)(55112099003)(20052099010)(261021135927099003)(261026135527099003)(261022075727099003)(261021123027099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026140227099003)(261021133027099003)(261021130227099003)(261026130827099003)(261026121527099003)(261022115727099003)(261021121427099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7IC0iKN+CD7xTxl4aeukiyozJNZxsLNv+XZw1mIDQUz9sQtq4tyySM6XqvJ/?=
 =?us-ascii?Q?q4HuQ+nAu0qEiYuPEWXd69jC+638LiiUilWTi+yCnPwukC6MPeIR0uZg3un+?=
 =?us-ascii?Q?TukJFL5quLZfQm67QKk0vE9uME/5mFIasLPxXC1A69MdDOjtFqudyfUPoLQq?=
 =?us-ascii?Q?gZPveArBc0CYLhtAWV1hqKxcy14ISPy1oQTFZSgofp0OF4VCuAGP0zIGdOR6?=
 =?us-ascii?Q?1EbP++Vz7XyMO9gOvfEbZOzHKWEs3lko5E/x3FFnN+LEDOe+lhabGkDodq/d?=
 =?us-ascii?Q?Wft0P0Nxco5Tdz3fG5GND/iypOa4VAoiozXU6g2YqzyehO++ei7dLtGDK5oX?=
 =?us-ascii?Q?HhvW0l7bFSa4OsXnqYmRhNIx4EPR9uKtGf5AnfuSvbR1BtaVVM85BHwQviwr?=
 =?us-ascii?Q?rQqwuNAbudxBElhR2mHlHMnc8J1DFzVHMMYV9k6tOo8DuahNailHkM691D2i?=
 =?us-ascii?Q?25VvJzhG9+0zE/ZFh1Wm8eLIzDGUZZgaJvNlZ5orma4U+4YEArPGg5KjmeWG?=
 =?us-ascii?Q?rLlwJ8KXhaxQG7HMw5AlrIo7cBhjAz9XANQ/698MMDQn4zKiiOdGLZyOVXBy?=
 =?us-ascii?Q?YbqFw4OhHj0LwuSlL2TMUKlnUUZne46jzl//D3NHNmtNCLVezYT82pYZ4t7k?=
 =?us-ascii?Q?yZsjIQtYcH36F23TJwoSYjLVG5CJRW+xoovROWS4aYL5aYKMD1dXekEW2HTc?=
 =?us-ascii?Q?Z4QYezr+EfBh4J97Cyae8L0yI7K8AEVn8c5TPKwwNpRs+SohikaliXdskfRe?=
 =?us-ascii?Q?/SAbTR0CJapze4QY1n0nNndw2oc4wZe/SFwjuL1WFesZ74jLK3lIaUkrIKKA?=
 =?us-ascii?Q?o+3ftxHZQZdUkPvfIoDrMYkDcWjNrobyTn6P+MQ7nVzqXtM/YyCZ1zHYvlR5?=
 =?us-ascii?Q?ieGYVe3B71rNQq3t6/msnD/Gm5p1nJllgUJyWeNDXha0MiZ99fpWxEOxILKt?=
 =?us-ascii?Q?0/TnvObzYOT60p7UtxeP3jfGHqIjlP+7f+JSIZmg4Df/49myAo3+J7UgYpyX?=
 =?us-ascii?Q?dzNF719iC+CN4BWmrksTNYAJLeYDVBfRdkxWibsS8bL8XBUacHi3OB/aYa6r?=
 =?us-ascii?Q?9NL8wgajxMYfvABMSrEndNb2BLobJ5ePX+j90/ar6HJzW1zxMa5zmtAjWeIa?=
 =?us-ascii?Q?8M3lrxWDlWd7nDraqwDsOAuTQ+t+jIWmajCcKIXyhemCiKORkf4bdZh65+AH?=
 =?us-ascii?Q?XiPcNupDYrXmV1R7L2fOh+zzmKOPiH9ZHNF/vXiRhxcqPKpBAjtrPK4l8DGx?=
 =?us-ascii?Q?3F40PS6lJ9Q4/KFbp34PGkz4WU2laVFZGIRQ0XsWVeleRtqfh11qbnmXdzLS?=
 =?us-ascii?Q?zga72ikeHIHCyfzrNlyjL/3xP7vIgMacu56iJs4wG29eRAgJPV6kS4NBpCe3?=
 =?us-ascii?Q?gAcNOvc5ssn/+Csm84ao8v8x9CrB2PQNcs3aV0VApz3lXH+zIsaAVcqgHrTk?=
 =?us-ascii?Q?zpnSskwvNcLc++L9qRe4VoddtAumH/6ESor7C6nfyLrSJjjTT3dx+1lP650A?=
 =?us-ascii?Q?m9TZvWHD5rAw4BBA1UXbcyPCcRHNOXaZ3AT8gilKXqWRFDD/jCJUTBWnejkN?=
 =?us-ascii?Q?dZ8/X5RPjFGRwIx2JNNxGrtN0ctBQVBsnf+tM1AW94Myf0XeYMdSJEJuitYW?=
 =?us-ascii?Q?ZPNH4VYX2HeuKJFuqwdryERWPIf3N2yMHBkm58EVt51XKOF6GTidqPoAlncX?=
 =?us-ascii?Q?I8Aci7YQSLsEZbO5t1vA4XkL0BRbQbykG2aOY6w3ro0WIshSfpks7sEPAywy?=
 =?us-ascii?Q?ZgvQCy2RR9ZP6OhFo0JiqRrzwWmTa3g=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 136a5b08-a393-4637-4cba-08df5f77ee86
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:41.9789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j3FIsQiBA0Eb0pJWzrLoyUd8+ZiBvUo6DlHmTGpzsb31MCyc1Y8WhOJCdensHTTo2tt661Yje3NyjGdzy4JaFjgPhhRvVLBDiO7qFMO+NHE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5675
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25458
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
index cd0c57ee..fc2132a3 100755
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
@@ -332,17 +134,30 @@ get_junit_test_results () {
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
2.56.1

