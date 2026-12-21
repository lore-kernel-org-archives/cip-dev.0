Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52078.1797867289258424530
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=ruR5mVg0;
 spf=pass (domain: siemens.com, ip: 40.107.162.23, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RqJ6qUy8cwvP773Mpyd//MCDL1jwBcr5vMpWlIq+6X1Qv0Ph3oX+cycU3ZAWITdMFfX8dBafDXOw2bmhwNKUUR4R6wmF2Hu6tPWooz84caFBFX44T8ke5ae3p8RGWV0kTpQ9kLIF9ptk+EHcEGCvtdN0rCku84g2F8qLvJaw/D2klbmE2gH/Y89WCH6J5tM2eTJn8DMVQRBHv+VBfZ/4FrqAwa2FP3tCsGo8WVrJuwWw4156/5jMvhYuFYvaW3FilZ0pGw4tzC8nUB2yQgr5IDiZ9vXuQ9SITPUTJ48Spxb3Ic6OiFpN49qUEg2VqsP3meQpsiXO3kXwXZWQiBHwMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w7jl1M+IIdTu1NSBm/TOWMAODy8h2SJm9TD64PZ2dpg=;
 b=Ub/jXXXbEew64QV+ZVcSD4aGSrWcDKdKJwwNA7rj1VjdHEAEgQ1ykfqH0UuOmYMSHDlkBhHr+oLsFiiB0h0E/6cN0hEYZsyjQF+e6rJLqkbcUESyOW1MzmuAQsk2Ly4vuKdeRkHrImhrB0z03NIbCWYAayrWArEGbck3FqbFXS5cj8WQqjh282yF2JU8DVofS8WY4LVFSjPeUdlEZrqrruXOdGcFtE7e0hbYHBm9pZwP+fUIlFLwDgnkEJ9ghSgEeQaci6uUxY5l37U8sVgyrO5/nSTDjZXvKjV9Cn0uARyTR1yU4BeTD0l89Z00YVWWw6f/fAUgcQVHJOm3PAjLOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w7jl1M+IIdTu1NSBm/TOWMAODy8h2SJm9TD64PZ2dpg=;
 b=ruR5mVg0xbrwx2udihbRpTMPSeDKy1lz5O4XN1IaFWTS0sUCJPoxvNI2ejgMj8gVpi9At4DtmyrWJS4eIzWpFmySzhjhTwfx1IoccWHNsHGvJ5C0SGlyjtbrYgNpb5A1fq7xBrXvF342duCimKgQD/dqGG/LY604pkqKkzZqhmPZLFLaiVMWJb/HU9sJmECRdUih21iY0mM3/5Zh3ajZhgN4u2RkPmNmnhogISkZaM6ch1+1TgN7hIBLwu7o7bRIHrF4wZe59X7Cntt3M3i3caQkgI093SH+1rGKK0Bt5RJd1ZRBVDLWa+LmCU/G/BbYo2GCLDzH96kzT7n1to4T1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by GVXPR10MB8198.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:44 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:43 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 7/7] doc: describe the LAVA job generator
Date: Mon, 21 Dec 2026 16:34:31 +0100
Message-ID: <20261221153431.905532-8-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|GVXPR10MB8198:EE_
X-MS-PublicTrafficType: Email
client-request-id: ae902a19-66ca-4399-87b7-b8007a4f366a
request-id: c219ed9b-adcc-4d0c-55f4-08df5f77eef2
X-MS-Office365-Filtering-Correlation-Id: c219ed9b-adcc-4d0c-55f4-08df5f77eef2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|11063799006|10136099003|12006099003|9063799003|6133799003|261009223027099003|3023799007|13003099007|55112099003|22082099003|18002099003|261022115727099003|261021135927099003|261026130827099003|261021130227099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261022113327099003|261026140227099003|261021133027099003|261026121527099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: BshoMtvrrFnPZXx4+hCmy36uZ1wdrDaVmtS3wRy4PLNTw0BLNmwPHxgyc/iPJ1zf17d/z1Qlwb5SQcrJrriCR95fOF7pYIN6rOiLpHD5U7FH1Q7BBrY8FE7i7F5HuHRv3B6qSbT5EFManIf/k8y4DxCPKexBEhh9ojpEjZg2bBA1tx9xLWZ9o4mzZ/12ZCtcq/uBLfYP7hiJEuJiJ49hSGfP4jwpRKsI1ieSLKTY6gNjRo1zYYEGXnNX3TctDYGk1eND5ONiiF5E39Mr6QPJw82o1+Rp5742OkHzfvMHEY4egG1I03MH+D8dm0Y+B0ZKfwHbXhfRaL23f3h7efun27t1psbq+JCm+qjdqBOPyBX76uHjOGmDgyNQ+tgoKA4YcG1Gs8O6j9QpR4qSrIXlv/ARHlR8l8tI6IqIzUwV0sYjPC2t4ohNshJyimn8UZgf5U+8yoK00m9sG/I4txmzUZSLZH2MsxLws2cE7P6EOeUbfJHncXZt6hd6l03maoUMog2upBBveI8PWnKXL9BMiVXCP8zQJY7z3CjDEBBBxulX69WOE/J3H2Ej7iPnmaumoGNh5IuroFfJch62aByeEzT5kKbg/bErVGmE7Ecpod9RQTacCGmqZXB6+nI9wAli
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(10136099003)(12006099003)(9063799003)(6133799003)(261009223027099003)(3023799007)(13003099007)(55112099003)(22082099003)(18002099003)(261022115727099003)(261021135927099003)(261026130827099003)(261021130227099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022113327099003)(261026140227099003)(261021133027099003)(261026121527099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2/ekG0QCf3/kZuqmBKK+eT2VQETaYqGp95w2l6d8esQwM3iCh3XyAwGKn+x4?=
 =?us-ascii?Q?ncx1gjBGkP1NxpimJ9+G/9L0FnvGz8OZ4iJ4uCXLRv04JmN/LIKJR+RrIhPg?=
 =?us-ascii?Q?HeI3/ahJ6WYWv05N8zI+80tX7/4dlPWVgGHHoTF0NhFDb1Gqv+LB1aS7vyfv?=
 =?us-ascii?Q?2V85V44MdLlZTEE+5wbVUoi2BYysWVoYsn9t33GgcD1H9rIPiK+skKNT21wX?=
 =?us-ascii?Q?SfzWfsqum1xrdgqQ+N4/gywMiygGg8ncdJQr35s1FsPd0YZ6II1oVFqo5Wxi?=
 =?us-ascii?Q?TNOV3NbHvDvhu4KvDrianGWRvcpsdrO08wmrzDrbUCPhcoAucr3CELkB6n1K?=
 =?us-ascii?Q?KmQAsI9LuFfaA5EApkCJjQZZ30lQwfmH6zLu1GgT+pU7Ui0PhFxcVKgko9XZ?=
 =?us-ascii?Q?FfNi0bNtmxByY5BazpTNIrr6pygWhTGR7pgKAhrhWSvKWNXzuWioH/Nc2v0K?=
 =?us-ascii?Q?uHKhag4YnFUG+jVOjvK0emWuv/bBOaaLqL9vQG6YIoE1GOzeut+pm1Auo8ru?=
 =?us-ascii?Q?3s9KOKGHXcZ0O+CfuEzM3r0ttBElO++7bR5XklMi22Pwjx8kjLsAWRBBJ8jZ?=
 =?us-ascii?Q?kSVj1BXMOVMklJTFtzp2CD9O56L26G0bwn+wzl0UUVkUo49MqCtq3TWXxuRk?=
 =?us-ascii?Q?9RXMgx1hGt3UYIpU+GHfTUjTogjNvlpNYz8zRuqrlcmb2HoBhexcpVI/Iyfy?=
 =?us-ascii?Q?wGYVUXLofYw1L1vAIoyd0uOLeanEE8wHDnpIMKyh9eMDH6Kj8ssANP1u2lyg?=
 =?us-ascii?Q?H9JC+S5qiNy1HP3A7Lm1WU+BQ6RnWGRzq14GxEmt1P1wWmdqABFqpvbiWMcM?=
 =?us-ascii?Q?Dsd5YXRpNBcxegfG3TTq5MBBgnJb7unPQR6Y0LLectdCve52YSkHJ6jfqrId?=
 =?us-ascii?Q?GDvrFK95b5rxTDtZoSLvxbCMQspZEUoeAR+des1xVM8kcfH55nJmH5ziQWAo?=
 =?us-ascii?Q?MILdE97eJr8sulQBWmQYknBev8JlaOHssk9tU3UqZCXoo6rIMjZvRwR/P6CN?=
 =?us-ascii?Q?L99NLHxjcbYuONie0DdlkYAzv8OxccYx8KytuIq1w/iPxB+NPEWxcqW32pKH?=
 =?us-ascii?Q?kQy0Eqlqe7VUmEeLJnuXHQoslqPuWY52mDqUBcx+E604SjxYKPjtfEnmGYDx?=
 =?us-ascii?Q?pCqayVwv0uYsT0HOnuuMVSITYdG3y145hzzKHnIKwlVkHCKK5V39EQ4LFOXZ?=
 =?us-ascii?Q?UTheGck/CmfMhUxzdXYo14Yku/qbFiRNzr0Bv9/rIhz1g11FS80yKJYAhj8o?=
 =?us-ascii?Q?aIxQUpaLfmaoUjSzCuomrjgWXLARt8h+t0h1mszjJAcqd5xMV4DeFiICn7Nt?=
 =?us-ascii?Q?qyonBt6oSAkWcwc+Nm73flapUOvF0HZAQawOby0qnFQgoK5v4Xt6BeEzIo9E?=
 =?us-ascii?Q?+VWQIW3EFW7qM2nm00qF+xEjynU7ZNVBneRGFC5MmPASsVj6jGGXjwWwMrEC?=
 =?us-ascii?Q?5MFBY7Qtkn4Xr7YFyuzB/t9rlxtUN2VdagueyMIGE4+sfEyFcc5CnEDRou+2?=
 =?us-ascii?Q?SHb9UCg34fVKqNwIeL4PBgVl+Jn0ReAFgCaS80q1zhZdx/2+r3rjWYW9yrQo?=
 =?us-ascii?Q?qykgBop2Rs/PwDqdjSLnfjafh6ycGddS53kJkx3z+i4pZ+N6E+PdhRjWlwCE?=
 =?us-ascii?Q?z+DAhhyG/xxCZAAZlgqxjOf+Tq8Ub9XAV9xZmO//CovAF5qmPhfWhpwk+yyv?=
 =?us-ascii?Q?8daoletOnFLo7o/osOqMSb1jAuNswgUc6/DcgZMaDR/WdV2yBbsXLVGGNwAD?=
 =?us-ascii?Q?mfzSPeBNUAlo0IXSa0fTJLUG7teQKWY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c219ed9b-adcc-4d0c-55f4-08df5f77eef2
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:42.5785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3ExiOyMwd9IbrA6P0ihoBApiZmvmrqkPn+eZP5Bh4lUnMLjTEw0/gUemzRPKcdCVhkkAy/t5WDUfNXQ/bwMXA5OTYSYDGqKm4jviVYEMUFw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8198
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25459
Content-Type: text/plain; charset="utf-8"

Rewrite doc/README.lava-testing.md for scripts/lava_jobs.py: how to
generate a job locally, and the variables that the templates can use.

Add tests/templates/README.md, which explains how a job is built from
jobs.yml and the templates, with examples for the common changes: a new
negative test, a test with its own blocks, values per target, a new
flash device, and a new variable.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 doc/README.lava-testing.md |  90 +++++++++---
 tests/templates/README.md  | 293 +++++++++++++++++++++++++++++++++++++
 2 files changed, 366 insertions(+), 17 deletions(-)
 create mode 100644 tests/templates/README.md

diff --git a/doc/README.lava-testing.md b/doc/README.lava-testing.md
index c8c606e7..d3d853b1 100644
--- a/doc/README.lava-testing.md
+++ b/doc/README.lava-testing.md
@@ -1,29 +1,85 @@
 # CIP Core functionality testing with LAVA
=20
-This document explains how SWUpdate, Secure boot and IEC layer are being t=
ested using LAVA. The tests/templates directory contains functionality base=
d templates which are extended to LAVA job definitions which tests the resp=
ective functionality on QEMU amd64, arm64 and arm architectures. CI jobs ru=
n until the final health of all the submitted jobs is reported.
+This document explains how SWUpdate, secure boot, and the
+[IEC layer test cases](https://gitlab.com/cip-project/cip-testing/cip-secu=
rity-tests)
+are tested with LAVA. `scripts/lava_jobs.py` generates the LAVA job
+definitions from the Jinja2 templates in `tests/templates`. The jobs run o=
n
+QEMU amd64, arm64, and arm, and on the M-COM (x86-uefi).
=20
-## Templates
+To add a test or to learn how a job is built, see
+[tests/templates/README.md](../tests/templates/README.md).
=20
-#### IEC_template.yml:
-This template is extended to three LAVA job definitions which runs [IEC la=
yer test cases](https://gitlab.com/cip-project/cip-testing/cip-security-tes=
ts) on the QEMU security target. Here is a [reference](https://lava.ciplatf=
orm.org/scheduler/job/1143475/definition) to the IEC job definition.
+## Generate and run jobs
=20
-#### secureboot_template.yml:
-This template is extended to three LAVA job definitions which checks wheth=
er secure boot is enabled on the QEMU security target. Here is a [reference=
](https://lava.ciplatform.org/scheduler/job/1143474/definition) to the secu=
re boot job definition.
+To generate a job locally, you need Python 3.10 or later with
+`python3-yaml` and `python3-jinja2`. Run:
=20
-#### swupdate_template.yml:
-This template is extended to five LAVA job definitions in which three jobs=
 verify successful software update, partition switch after reboot and check=
ing whether bootloader environment variables(ustate) are updated. Here is a=
 [reference](https://lava.ciplatform.org/scheduler/job/1143538/definition) =
to the software update job definition.
+```
+python3 scripts/lava_jobs.py --test swupdate --target qemu-arm64 \
+    --release trixie --branch master --iec-timeout 30 --out /tmp/jobs
+```
=20
-The other two jobs i.e [kernel_panic.yml](https://lava.ciplatform.org/sche=
duler/job/1143642/definition) and [initramfs_crash.yml](https://lava.ciplat=
form.org/scheduler/job/1143643/definition) verify the roll back feature dur=
ing a fail case scenarios.
+The command prints the path of the file it writes. If the test does not ru=
n on
+the target, the command writes no file and exits with code 3.
=20
-## LAVA Setup
+In CI, `scripts/submit_lava.sh` generates the job of a test, sends it to t=
he
+CIP LAVA lab, and waits until LAVA reports the final health of the job.
=20
-The above mentioned job definitions shall be sent to CIP LAVA Lab for test=
ing. For local testing please follow the steps mentioned in [CIP LAVA Docke=
r](https://gitlab.com/cip-project/cip-testing/lava-docker/-/tree/cip-lava-d=
ocker?ref_type=3Dheads#linaros-automated-validation-architecture-lava-docke=
r-container) to have your own setup.
+To run the jobs on your own LAVA instance, see
+[CIP LAVA Docker](https://gitlab.com/cip-project/cip-testing/lava-docker/-=
/tree/cip-lava-docker?ref_type=3Dheads#linaros-automated-validation-archite=
cture-lava-docker-container).
=20
 ## LAVA template variables
=20
-* `architecture` : This variable represents architecture of the QEMU secur=
ity target on which the test is done.
-* `project_url` : Default value is `https://s3.eu-central-1.amazonaws.com/=
download2.cip-project.org/cip-core`.
-* `branch` : This variable represents the branch on which the pipeline is =
triggered.
-* `distribution` : This variable is assigned with the `release` assigned i=
n gitlab CI configuration file.
-* `Firmware_args` : This variable is used only for `arm64` and `armhf` arc=
hitectures and it has boot parameters for the U-boot firmware binary.
-* `Firmware_url` : This variable represents the firmware binary artifact u=
ploaded in cip-project s3 bucket.
+Templates read a variable as `{{ name }}`. The generator sets the first gr=
oup
+of variables from the command line and the target. Tests set the second gr=
oup
+in `jobs.yml`. The third group has defaults in `defaults.values` of `jobs.=
yml`
+that a test, a target, or a job template overrides.
+
+### Set from the command line or the target
+
+| Variable | Meaning |
+| --- | --- |
+| `branch` | Directory of the build artifacts on the download server. CI p=
asses the pipeline ID. |
+| `distribution` | The `release` of the GitLab CI configuration. |
+| `project_url` | Base URL of the deployed artifacts. Set it with `--proje=
ct-url` or the `CIP_LAVA_PROJECT_URL` environment variable. Default: `https=
://s3.eu-central-1.amazonaws.com/download2.cip-project.org/cip-core`. |
+| `architecture` | The target, for example `qemu-arm64`. |
+| `image_url` | URL of the image of the target without the file extension,=
 for example `<project_url>/<branch>/qemu-arm64/cip-core-image-security-cip=
-core-trixie-qemu-arm64`. |
+| `context_architecture` | Architecture part of the target, used in the LA=
VA context. |
+| `firmware` | `true` for qemu-arm64 and qemu-arm. The deploy then adds th=
e U-Boot firmware image. |
+| `imageargs` | QEMU arguments of the target. |
+| `platform` | `flash` for a device on which the whole disk is flashed, ot=
herwise `qemu`. |
+| `device` | `qemu`, or the device of a flash target (`flash_devices` in `=
jobs.yml`, `mcom` for x86-uefi). Selects blocks such as `header/<device>.ym=
l.j2` and `deploy/<device>.yml.j2`. |
+| `IEC_TEST_TIMEOUT_MINUTES` | Timeout of the IEC test (`--iec-timeout`). =
Only the IEC test needs it. |
+
+### Set per test
+
+| Variable | Meaning |
+| --- | --- |
+| `test_function` | Name of the test. On the M-COM, the job name is `mtda-=
mcom-<test_function>`. |
+| `job_title` | Test name in the job name. |
+| `steps` | File in `tests/templates/steps` with the shell commands of a n=
egative test. |
+| `updatestate` | Expected bootloader environment variable `ustate` after =
the update. The default is 2. |
+| `start_monitor`, `end_monitor` | Boot messages that the secure boot nega=
tive tests wait for. |
+| `artifact` | Artifact that a secure boot negative test changes. |
+| `reboot_without_confirm` | `true` adds the actions that reboot without c=
onfirming the update. The default is `false`. |
+| `swu_suffix` | Empty (default), or `-broken` for the tests that deploy t=
he broken update image. |
+
+### Variables with defaults
+
+Tests and targets override the job variables in `values` and
+`per_arch.<target>.values`. The job templates set the block parameters wit=
h
+`{% with %}`.
+
+| Variable | Scope | Meaning | Default |
+| --- | --- | --- | --- |
+| `disk` | job | Guest disk name. arm64 and arm use `vda`. | `sda` |
+| `efi_name` | job | Bootloader file name. arm64 uses `bootaa64.efi`, arm =
uses `bootarm.efi`. | `bootx64.efi` |
+| `overlay` | job | Name of the M-COM overlay archive. The M-COM software =
update test uses `overlay-2.1.1.4`. | `overlay-1.1.1.4` |
+| `start_message` | job | Message that shows a successful boot after the u=
pdate. The kernel panic and initramfs crash tests set the message they expe=
ct instead. | `kernel: C:BOOT1:linux.efi` |
+| `confirm_command` | job | Command that confirms the update. The reboot w=
ithout confirm test does not confirm. | `bg_setenv -c` |
+| `boot_timeout` | block | Timeout of the boot in minutes. | 25 |
+| `boot_message` | block | Message that the boot action waits for. A job t=
emplate passes `start_message` here. | none |
+| `downloaded` | block | `true` deploys the image that an earlier action d=
ownloaded. | `false` |
+| `test_number` | block | Number in the name of the test `swupdate_check_u=
state`. | 2 |
+| `inline_name` | block | Name of the test definition of `test/swupdate_in=
line`. It must be unique in the job, LAVA rejects duplicate names. | `sampl=
e-test-1` |
+| `second_boot`, `secure_boot` | block | Select the variant of the M-COM b=
oot block `boot/mcom.yml.j2`. | `false` |
diff --git a/tests/templates/README.md b/tests/templates/README.md
new file mode 100644
index 00000000..99fb7870
--- /dev/null
+++ b/tests/templates/README.md
@@ -0,0 +1,293 @@
+# LAVA job templates
+
+`scripts/lava_jobs.py` uses Jinja2 to build LAVA job definitions from the
+files in this directory.
+
+```
+jobs.yml   the tests: which job template, file name, targets, and values
+jobs/      one Jinja2 template per kind of job; it includes the blocks
+blocks/    one part of a job, in a folder per LAVA action: header/, deploy=
/,
+           command/, boot/, test/
+steps/     list of shell commands that a test action runs on the target
+```
+
+## Prerequisites
+
+You need Python 3.10 or later with `python3-yaml` and `python3-jinja2`. To
+validate a job against a LAVA server, you also need `lavacli` and an ident=
ity
+for that server.
+
+## Run the unit tests
+
+Run all tests, which are in `tests/lava_generator/test_lava_*.py`, and the
+style check that CI runs:
+
+```
+python3 -m unittest discover -s tests/lava_generator
+python3 -m flake8 --max-line-length 100 scripts/lava_jobs.py tests/lava_ge=
nerator
+```
+
+To run one file, name its module:
+
+```
+python3 -m unittest discover -s tests/lava_generator -p test_lava_qemu_job=
s.py
+```
+
+## How a job is built
+
+For one test and one target, `scripts/lava_jobs.py` does the following:
+
+1. Collects the values. A later source overrides an earlier one:
+   - the command line (target, release, branch, project URL);
+   - the `defaults.values` in `jobs.yml`;
+   - the `values` of the test;
+   - `per_arch.<target>.values`.
+
+   The generator derives `platform` and `device` from the target. `platfor=
m`
+   is `qemu` or `flash`; `device` is `qemu` or the value in `flash_devices=
`.
+2. Renders the job template `jobs/<template>.yml.j2` of the test:
+   - The template starts with the header block `blocks/header/<device>.yml=
.j2`.
+     For QEMU it also holds the `context`.
+   - It lists the `actions` by including blocks. A block is a list item su=
ch
+     as `- deploy:`, `- boot:`, or `- test:`.
+   - `{% if platform =3D=3D "flash" %}` selects the blocks of the device
+     (`blocks/deploy/<device>.yml.j2`, `blocks/boot/<device>.yml.j2`, and =
so on).
+   - A block that needs shell commands includes `steps/<steps>.yml.j2`, wh=
ere
+     `steps` is a value of the test.
+3. Parses the result as YAML and writes it. Because the generator renders
+   the template before it parses the YAML, a line such as
+   `arch: {{ context_architecture }}` is allowed, although the template al=
one
+   is not valid YAML.
+
+### Variables and shell code
+
+A variable is written `{{ name }}`; `doc/README.lava-testing.md` lists the
+names. A variable without a value stops the generator with an "is undefine=
d"
+error.
+
+- Shell variables such as `$LAVA_JOB_ID`, `${file}`, or `${#array}` are no=
t
+  variables of the generator and stay untouched.
+- The Jinja2 comment delimiters are `<#` and `#>`, so `{#` in shell code i=
s
+  safe.
+
+## Keys of a test in jobs.yml
+
+| Key | Meaning |
+| --- | --- |
+| `template` | File name in `jobs/` without `.yml.j2`. |
+| `output_name` | File name of the job, a format string over `{test}` and =
`{target}`. |
+| `also_on_flash` | `true` if the test also runs on the flash devices (`fl=
ash_devices`). The job template then needs a `{% if platform =3D=3D "flash"=
 %}` branch. |
+| `targets` | Optional. Restricts the test to these targets, for example `=
targets: [qemu-amd64]`. Without it, the test runs on `defaults.targets`, an=
d on the flash devices if `also_on_flash` is `true`. For any other target, =
the generator writes no job and exits with code 3. |
+| `values` | Values for the templates, see `doc/README.lava-testing.md`. |
+| `per_arch` | `{<target>: {values: {...}}}`, the values that differ for o=
ne target. |
+| `swap_ovmf` | Boot with the OVMF keys of the other release (mismatch key=
s test). |
+
+To add a test, start with the example that fits:
+
+| Task | Example |
+| --- | --- |
+| Run new shell commands in an existing kind of job | [Example 1](#example=
-1-a-new-negative-software-update-test) |
+| Add a test with its own blocks and job template | [Example 2](#example-2=
-a-test-with-its-own-blocks) |
+| Change values or messages for one target | [Example 3](#example-3-differ=
ences-between-targets) |
+| Run tests on a new flash device | [Example 4](#example-4-a-new-flash-dev=
ice) |
+| Add a variable | [Example 5](#example-5-a-new-variable) |
+
+## Example 1: a new negative software update test
+
+The test applies an update whose `sw-description` is removed and expects
+swupdate to refuse it. It differs from the existing negative tests only in
+the commands, so it uses the same job template.
+
+1. Add the shell commands as `steps/missing_sw_description.yml.j2`. Each e=
ntry is
+   one command. The generator fills in `{{ distribution }}` and
+   `{{ architecture }}`:
+
+   ```yaml
+   - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/down=
loads/common/cip-core-image-security-cip-core-{{ distribution }}-{{ archite=
cture }}.swu --output /root/update.swu
+   - mkdir -p /root/swu
+   - cpio -ivd --directory=3D/root/swu < /root/update.swu
+   - rm /root/swu/sw-description
+   - swupdate -l 5 -i /root/update.swu > /root/swupdate.txt
+   - if grep -q "sw-description" /root/swupdate.txt; then echo "verificati=
on successful"; else lava-test-raise "Fail job"; fi
+   ```
+
+   `$LAVA_DISPATCHER_IP` and `$LAVA_JOB_ID` are shell variables on the
+   target; the generator does not change them. The last command decides th=
e
+   result: `lava-test-raise` fails the job.
+
+2. Add the test to `jobs.yml`:
+
+   ```yaml
+   swupdate-missing-sw-description:
+     template: swupdate_negative
+     output_name: "{test}_{target}.yml"
+     values:
+       job_title: software update testing
+       steps: missing_sw_description
+   ```
+
+   - The key `swupdate-missing-sw-description` is the test name. Pass it t=
o
+     `--test`; CI uses it as `test_function`.
+   - `template: swupdate_negative` is `jobs/swupdate_negative.yml.j2`. It
+     contains the header, the TPM action, the deploy of the image and the
+     `.swu` file, the boot, and the test block `test/swupdate_inline`, whi=
ch
+     includes `steps/<steps>.yml.j2`.
+   - `job_title` is part of the job name (`{{ architecture }} {{ job_title=
 }}`
+     in `header/qemu`).
+   - Without `also_on_flash` or `targets`, the test runs on the `defaults.=
targets`
+     of `jobs.yml` (qemu-amd64, qemu-arm64, and qemu-arm).
+
+3. Generate the job and validate it against the LAVA server:
+
+   ```
+   python3 scripts/lava_jobs.py --test swupdate-missing-sw-description \
+       --target qemu-amd64 --release trixie --branch master \
+       --iec-timeout 30 --out /tmp/jobs
+   lavacli -i <identity> jobs validate /tmp/jobs/swupdate-missing-sw-descr=
iption_qemu-amd64.yml
+   ```
+
+   `--branch` is the directory of the build artifacts on the download serv=
er
+   (CI passes the pipeline ID). Review the generated file before you submi=
t
+   it, because LAVA runs this file.
+
+4. Add a unit test for what is specific to this test, in
+   `tests/lava_generator/test_lava_qemu_jobs.py` (M-COM jobs:
+   `tests/lava_generator/test_lava_mcom_jobs.py`). Here, the job must cont=
ain
+   the commands:
+
+   ```python
+   def test_missing_sw_description_steps(self):
+       job =3D build("swupdate-missing-sw-description", "qemu-amd64")
+       self.assertIn("rm /root/swu/sw-description", list(all_strings(job))=
)
+   ```
+
+   `build()` (from `tests/lava_generator/lava_test_helpers.py`) generates =
the job like the
+   command line does, with branch `br` and release trixie. See
+   [Run the unit tests](#run-the-unit-tests).
+
+5. To run the test in CI, add one job per target to `.gitlab-ci.yml`:
+
+   ```yaml
+   test:qemu-amd64-swupdate-missing-sw-description:
+     extends:
+       - .test-cip-core
+     needs: ["build:qemu-amd64-base"]
+     variables:
+       target: qemu-amd64
+       test_function: swupdate-missing-sw-description
+   ```
+
+   `.test-cip-core` calls `scripts/submit_lava.sh`. The script generates t=
he
+   job with `test_function` as `--test`, validates it, and submits it. `ne=
eds`
+   names the build job that deploys the image that the test downloads.
+
+## Example 2: a test with its own blocks
+
+A test that no existing job template fits gets a template of its own, buil=
t
+from blocks. A block is a list of actions:
+
+```yaml
+- test:
+    timeout:
+      minutes: 5
+    definitions:
+    - repository:
+        metadata:
+          format: Lava-Test Test Definition 1.0
+          name: sample-test
+          description: "check the kernel version"
+        run:
+          steps:
+            - uname -r | grep -q {{ context_architecture }}
+      from: inline
+      name: sample-test-4
+      path: inline/sample-test.yaml
+```
+
+1. Save the block as `blocks/test/kernel_version.yml.j2`.
+2. Copy `jobs/iec.yml.j2` to `jobs/kernel_version.yml.j2` and replace the =
include of
+   `test/iec.yml.j2` with `{% include "blocks/test/kernel_version.yml.j2" =
%}`. Omit
+   the `{% if platform =3D=3D "flash" %}` branch if the test runs only on =
QEMU.
+3. Add the test to `jobs.yml` with `template: kernel_version`, an
+   `output_name`, and `values`. Add `also_on_flash: true` only if the test=
 also runs
+   on the flash devices.
+
+The order of the includes is the order of the actions. Do not copy a block
+that differs in a few lines. Give it a parameter instead, for example:
+
+```
+{% with boot_timeout=3D5, boot_message=3Dstart_message %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% endwith %}
+```
+
+`doc/README.lava-testing.md` lists the block parameters.
+
+## Example 3: differences between targets
+
+`per_arch` holds the values that differ for one target. From `jobs.yml`:
+
+```yaml
+secure-boot-unsigned-bootloader:
+  ...
+  values:
+    start_monitor: Access Denied
+    end_monitor: "BdsDxe: failed to load Boot"
+  per_arch:
+    qemu-arm64:
+      values:
+        disk: vda
+        efi_name: bootaa64.efi
+        start_monitor: Image not authenticated
+        end_monitor: EFI Boot failed!
+```
+
+`values` overrides the values of the test for this target. Here, the arm64
+firmware prints other messages than OVMF on amd64, and the guest disk and
+the bootloader file differ.
+
+A text that differs between tests, not between targets, is a variable with
+a default in `defaults.values`, for example `start_message` and `confirm_c=
ommand` (see the `kernel-panic`,
+`initramfs-crash`, and `swupdate-reboot-without-confirm` tests).
+
+## Example 4: a new flash device
+
+A flash device is real hardware on which the whole disk is flashed, for
+example the M-COM (x86-uefi). It runs the tests that have
+`also_on_flash: true`, and the job templates switch to its blocks with
+`{% if platform =3D=3D "flash" %}`.
+
+1. Add the target to `flash_devices` in `jobs.yml` as `<target>: <device>`=
.
+   The target is the directory of the images on the download server.
+2. Add the blocks of the device, named by the device: `header/<device>.yml=
.j2`
+   (the LAVA device type and the job name), `deploy/<device>.yml.j2`,
+   `boot/<device>.yml.j2` (takes `second_boot` and `secure_boot`),
+   `deploy/<device>_swu.yml.j2`, and `test/swupdate_<device>.yml.j2`. Copy=
 the ones
+   of `mcom` and change what differs. A missing block stops the generator
+   with "TemplateNotFound".
+3. Set the values that differ in `per_arch.<target>.values` of the tests. =
For
+   example, the `swupdate` test sets the overlay name for x86-uefi:
+
+   ```yaml
+   per_arch:
+     x86-uefi:
+       values:
+         overlay: overlay-2.1.1.4
+   ```
+
+4. Add unit tests like `tests/lava_generator/test_lava_mcom_jobs.py` and t=
he jobs to
+   `.gitlab-ci.yml`.
+
+## Example 5: a new variable
+
+To use a new value in a block, for example `{{ swu_name }}`:
+
+1. Write `{{ swu_name }}` in the block. If the value can contain free text
+   (spaces, `:`, `#`), add the name to `QUOTED_VALUES` in
+   `scripts/lava_jobs.py` and write it as `{{ swu_name | q }}`.
+2. Set the value in `values` of the test (or `per_arch.<target>.values`). =
If
+   most tests share it, set a default in `defaults.values` in
+   `jobs.yml` instead. A test that uses the block without a value
+   stops the generator with "'swu_name' is undefined".
+3. Document the name in `doc/README.lava-testing.md` and add it to
+   `GENERATOR_VARIABLES` in `tests/lava_generator/test_lava_fragments.py`.
--=20
2.56.1

