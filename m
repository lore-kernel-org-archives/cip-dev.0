Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11580.1796134570363559887
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=RBgjnn/c;
 spf=pass (domain: siemens.com, ip: 52.101.69.54, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FALr9Mlae160W+m9669aXYpqX/0FFIv/htoqDAvfhE/XbPVXYHMuBVhybO7lWzI5AABEysmpGh0c4JagcR2fvJDgrLdf1UIPzpcwx7n8ZcuRjVer6u3q8tNdyXWZa38yV9Fo2fsajN2OqtcQjk270lbL1dnvMdV9b1g8qkixh1p9/qI9PoIKjLJjwGAw7d9TUunYKNpo3H56b1U+O9pu+UHMP4elK4QH0u4TNVI85XWRNPipr1WdT2jcLw6NljKW/RLYQlm4UZFj+3+ALXMt3j6wXE+ZyhKLRTC8zjW2Wf5cxAAflewjPY4waT8azgCU5G/XDMjVPzU5SqpDWy7MrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x6Fun67Dw+4DD3mnSwfxSVtsNiW2S1LIdVR7iFGkVMo=;
 b=VXQAScV1vP0lGmDwshuG6QfpcwT+7AXZtiR1zuBxGxqeKofMBDA/7DwBD9YS3OUwVJACGGa4j63xnHU6ma4fDAs2TBTD5hbXGZGfH6cWKShU2ljG9y/XaZO2PFNQzQY3GxD1lI/W4WfEKcWHt6XkryGWclcLfLOm6sBwuu9I+gXoUMRdeMGQqqscqRJCruXagov7pgFlENUMP7ub4CWumkYU5EdgXdDWUVdSxBfa5YkzMRqKcD74KniUjim1FHDwRxFjUqA9Ap3rGUoUete7QJS2QqF6JuJmLo5nz7ViEPLK95qBiStv1/ds5zulqM85u1kZyKsflCOGmtfoePHoyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x6Fun67Dw+4DD3mnSwfxSVtsNiW2S1LIdVR7iFGkVMo=;
 b=RBgjnn/cVqRQKoY+6Urv2QWm5sUCsmh4SBcheTyRPkYZIkKH2oUx1pOgYxQ7U5KtgD6dk7iYiDDDGoOpouZ4d2SxTXE6uHUB7ry7AmO4byIM4ckOG8rtRieizSDjb+xeqQ4Ql6p5DUZU5u4T08rsIVeUpMGFdD6UsH5l8Y9dYI/GgtHOWfFU5COOnNuZ6zYhziqsjSy53ILho+NReMDV18Am/gykXy35x7/mdVW1gUeFGwEE/1yByaWFCkRQXljedyfGXxslBA5MXY3cvDIJUS6ZrrTKhxKxNlQqLXHjzK8s5eS3+vjRuzRv1dlU781+GhROyQO06nL74xN8fNPFKw==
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
Subject: [cip-dev][isar-cip-core][PATCH v2 09/10] doc: describe the LAVA job generator
Date: Tue,  1 Dec 2026 15:15:51 +0100
Message-ID: <20261201141553.379881-10-quirin.gylstorff@siemens.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8c2061e7-5310-4aff-ce57-08df4fb5a32e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|10136099003|12006099003|9063799003|261009223027099003|22082099003|18002099003|3023799007|13003099007|55112099003|10067099003|56012099006|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261022113327099003|261026121527099003|261022115727099003|261026130827099003|261026135527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: hBmP9qa4bGja32NHQSR+r+CX6guNTDhsJu0+i/mEXW/o2EvtAnSKmZsOnVexs0j7dNQUgwJngTmkjzjYcTxsXOY5mrv0EDc7N40qXYzqIAzAzs9s/afG/YPyh436r6r69cgYCImfDJx3WyOBWEq6O4/2+PM5Z2r5aNBcOnTrv3dYz4Pjb9TWF7KsEpZ92hYFkzWOleZaR9IEeSwhZaorYtgdrrp8DuzNYXb4n52dO6BbDF0WbJvEY1ieIz2a6m3BE9Vxtn9/Bz7+qDx5ajQbkbpOHVroYHz4WquARODc8vpnXzwp4U3dg17Q6of+wwD4p/aShckVxQcXC9TEFVRRRJpJHVDdQ7Sq31YdoquAfnA/T4fmxwnoHCImyn7rYLcr4Wldq/fuZyFxBiwaKYDsXEAiKzHSPirH6ncWl1B+qVhqWsW8bzFy6qMwIlVmPYM7uFbo93kYJQsmVReCgksCGRCUhXvN/zb4e1+lavqzsVZxjsc38yxbC85Jlk415GmIwmTNIvRe1g6/oRJUWqa42jLa4ElIyxI6+8OVi5WXOm46Mqnim1+IL6rrT1tGADJopnEl7JtPvAL+CyAzb7uZGPomq3SOudvzV6BCFMzJGfHBGSpgAbXF0DTPYWoSswE6
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(10136099003)(12006099003)(9063799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(55112099003)(10067099003)(56012099006)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261022115727099003)(261026130827099003)(261026135527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DWU+GTW5GEZCYdvVkgeCTRYEDHxKatjcfCTmZXmaVm+V6xB4i11TTjLg230u?=
 =?us-ascii?Q?dO3MR9cTKRSToN1wRExT7FDFXU3rJykOqUTkJE2p7oXF2OOFsaLEGpETfwly?=
 =?us-ascii?Q?kGHsl529L7PKVdaNd8NZzPqmz7hyTUDas76d0V7U1Ro+64HJhMmu+eKh5PdJ?=
 =?us-ascii?Q?sXhh+MMWzV4FlWIyWEpwk8H2QB5Di+ya7NMvRSq5+y+wDn4GAC6wl2PBSiKv?=
 =?us-ascii?Q?PoLoK3YjdFxdHxzIKj6yQ2z4+oh247S7oCF6zfJH5RLfwzql3iR7IaJapizp?=
 =?us-ascii?Q?2MFi6gODqNjkZ1qM1WlvxqY4nbMUtL3AVgaYMkrf7gX9ynG4E0JE7mWGRNVF?=
 =?us-ascii?Q?QH97RYKsxkEm7mqDverlXdhmLwlCNzltwYb6Zo4L63rAY63+HpF6Dqofh+o/?=
 =?us-ascii?Q?u5Pu+2IJwk/YBTohPbEr92R22jQ6yY/Gj7IxOfnY+eO60Ka95R0U+xqoYEJH?=
 =?us-ascii?Q?5iYHFirx2xhV5In91puf0IXjF2pbgIO2GkyHNF8lqP1TZ9ufOz/9lX1/FdlO?=
 =?us-ascii?Q?7QhqcxAfdrnAKDcsL86y9tGBxMf2/2jh8A0OVnGw6wUCdl5pN+di5wsnpYNN?=
 =?us-ascii?Q?PiKlMHP0iqyoYH2j/2TRf2bgNUu564D0HlXT+iDd/nvblyEzERRfu28S3xl3?=
 =?us-ascii?Q?0EdnBahvbkdvUaXhyuhtv3AmNmGCKVvML0cPfqhTT2Ghtt9WglOuLX6lRwKG?=
 =?us-ascii?Q?Z55c2J+ATTIYeldK89fRatFf3o3cG5f9Hmlq76KyeokrQncPLIi94gztvARU?=
 =?us-ascii?Q?KYNGeBbS8HOx5F/g93nb2Bpmokrmd+KwPwayawWjkOlI30ioDYr3kHu+7Lsg?=
 =?us-ascii?Q?q/rdfHlg+L2zoYQ3HZ/lvFHkl9LyNsBL/Iya/BJU7nVYtniHkZVBmbiwZJpq?=
 =?us-ascii?Q?2mKx+Ll4h1cIV5b7OVQ/rVZT00KLpKV0JvLI5Lp2ehpMx8k3mGWCLCaCwBq/?=
 =?us-ascii?Q?BAl2y2nVXgSfoP207aesnr1fFWI8zQWjXKk5LJTIQQXoVQ+ME4p87BNs6cpe?=
 =?us-ascii?Q?KV/iXntl3PslWgk9bcAk8KhlngA0AKgssMzqv/Smd+6TUPRatxgphX7VTFJQ?=
 =?us-ascii?Q?macFjKhj0MDY7bikV83Y58PEFt/FjrKeNzFJQ+bsHF4Gc/X8Ux/SenhXrUtT?=
 =?us-ascii?Q?0CLm7KZAwkgd9NwNRPsTyJXPiM8VY4kS+tPyMvWkHNCbvuvmd+NbCg4iEleS?=
 =?us-ascii?Q?Esy3w/u6mNGp9VBxnwfm7GYcmMzxXbwy52Rxlmibl/5THT/W1NSwc76ekE5l?=
 =?us-ascii?Q?kYI9eOT9HFJvP2mZCmJG8H3Jd7g7ITyC3/zAM5McuioioBaAAtfXN43ATMh4?=
 =?us-ascii?Q?6lA1CYMb/GOSEqZjXULs3anDpsYHD8IwXnb4xX5ifxmlwJpL7Umrm8aHhBM0?=
 =?us-ascii?Q?mCUx/Uxl6Txw29ke2Tikau6VmvYewEgjs5ZtLqUVwuIyAoCr+W3XXtt+5sOF?=
 =?us-ascii?Q?oYeVLJXjVvAYtuv/hmqzGl11uNp5/YqsY5oDHXTnwfyPMLR7aWVaS46KAQG4?=
 =?us-ascii?Q?Zk8pPUrpqknxAJxEXf6IEHGkq6gFW5nDl0z9JgJOGm5ngAXwQDAMxVAoncon?=
 =?us-ascii?Q?LfUyUL9fLySsjt2sS6vqqpRRkVsqFFhgAGwEhngggUw/XJkQG3m4djLdtb8N?=
 =?us-ascii?Q?IFJ5xs3D7laJZ78ztbEdlGCrYN42wMj/osDI+Sp/cPl3G6VG3qMqWtCWszAY?=
 =?us-ascii?Q?xscWWqLEh8rofR5NspM2vvZJ+9rujrWIFpmQ9Y3YCaB4X/KqrrdR9mRRsSom?=
 =?us-ascii?Q?9wu3dg+QXzdaBelPS3ocgqfSj7VfH/I=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c2061e7-5310-4aff-ce57-08df4fb5a32e
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:16:05.7252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kOeyWg6nuuvGatZjRZ+DAbE3g3WJ+Q5yJu3UeyMMTLUIT1EBbOwdqRgfgze3LZvAixMPAwUZ2EYnUCJ8k/z6DlvKlM+3tM8yXgj2TWCgumM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25263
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
2.56.0

