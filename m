Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11956.1796134566564675947
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 06:16:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=NvXAX4/q;
 spf=pass (domain: siemens.com, ip: 52.101.72.12, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0IxHJ5euJKYzTzD1hmHuNbiM9p3StGNwb29YeXgJ0XmwMwiQghiysTkHvj71qvP1mXpAIKaf/OUKwRppSTPYWa89D2gLVV8lq/Wad7JugwpBoPP6f/+KphUDkPVVJ/qelSvCXwstA0e+OUw863Ewu53qcWcgJDY4ioKuYaePVr08Gf+/sV3vcuQzQoOzI0NAX2+i0g/wNqAA7DJPYOEIz+9eNgGcxsOtI49sBndI1E4sT0sLyUE9O0M5iET4zG6C3S8xGFFmAt6/tPGkP7aCLU1Vu4T4eo1VaGHDuBfGmBNx+h8nMx/++wUYNTJ5BL4PPsL3itocO1ASQgYPBvh7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S1RF1ze+KDy4UmzF9Y1nHig1EwLbkDlPaR4c5bCDdCM=;
 b=wOY4KXHLx8ZIsXjK10hdejvV3MRtIkdDrKap/LhSUL6/Ee2b2Oc5BNw8jDHwPLnGfNnE54mEVt0mMOJYYjSPxWubwhBU9cj+jSOGesENl0joJDdhnp/mqk/su5POH8UhjANVpWrQHRF20ipSYp9JNbWOZT7VtzLcu9cUX8E8cO2KEjQDUxw4KGKfesDOZg4Fg8WsaOC3mgDw6bwHiac1Wdllpbdn9fexZ8SCCFqV4eQeIvAm8WFPcdM//dRbc+mY8aZ1XmzzaYdmHKNqLnmvBPX2TyNdxcpJ9Q+RSStGSscG2knEUwpNq0seMJpBxUtERgBX0PE4q7oS42Z4D//S7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S1RF1ze+KDy4UmzF9Y1nHig1EwLbkDlPaR4c5bCDdCM=;
 b=NvXAX4/qxQaCanZVIUgym9fVcmqNBFQ/rmJ7CsPcQqy6LL57vNofwRx3zbkdW+l3Aied06F+ckJau9AGR3cgHBSK8qyxVtkTmYPFraJyt00Q2O78bJeybK/AsKYUOLpWio7I+Rr6drk6Nfl8Sr6Ts8A0zLAUmnKpRXK4k4slmwBz7Bfjfs4AgtshAHS/IuXj7PC1u5TuZM46BT30aYImr29Cj8cGiQq4P0/Uv8y52Pa8kB0KEMG1Swpy8/3h0rSVInr4i/h1TsUDtrSgDMgm/HAu2sgNYkWIPCw3vG1Qbes+1zRRcE/EdEjj1CRYpjRpUSdjarUAySPCP1gGornQhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS4PR10MB5272.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:15:59 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%3]) with mapi id 15.21.0688.008; Tue, 1 Dec 2026
 14:15:59 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v2 00/10] zstd wic images and a Python LAVA job generator
Date: Tue,  1 Dec 2026 15:15:42 +0100
Message-ID: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR3P281CA0173.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a0::15) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS4PR10MB5272:EE_
X-MS-Office365-Filtering-Correlation-Id: 44c5c26e-b3de-4414-3da7-08df4fb59fa9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|55112099003|261026121527099003|260925021911599003|56012099006|260925021311599003|260925022911599003|10067099003|11063799006|261021123027099003|261009223027099003|261021135927099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|261028144727099003|261021121427099003|6133799003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: wGiJdfraKcU4rv5kKQWc89N0vAIYOTUw+YjCuHs1TifkKLFU50mkH0yRW5qgFvm6Ubg2Yb/OTKrgjuBBLivGgxdzrpNe3CbwTsuOCqVwZJBCgCjQew18jDTAH/QV81CsYn8p/KsDQNUSrPo4cEVR0ADZusg/WyXdFhKxr6vSGeVM7xB3K8BhXM1zNubspmpOsrYDTrWb2Ubx2sPw19x2T/ow6c3nRPF7wIJ1cbCqu74FXqBTIoT2vwJ0tGl37nsh4ZDbO1rTyw3xl5u8JSp2p2N/0VKZTwnFNxrzyhjpkaGkgOSUThcgNTLHAJDgCrGUFmVmTzd+SSDeBB3Xo61MqhOUe5aZChhSVCJH9KgF90kwNCl3uNbSgaEf5XQrDjrdwoYBXHsdjJdVuOY6P2wofIKqVjv7uVMad7MI664EtfWpM4gtmgwQsxOWj6E+zkaVWMRl1DCUzFZ5zHAlq97xOxa4NxwvAQxBh32gVh+lgo4x4WkHKr95lSrwTqbJuDbk1F7dxXAPlKr3cCrf1a3Xvc/xOoKe1L7W2F45+Hp6Sk+QN5KODPCBJYheMxZvhRGUXnJ9ghE83/VYK8RtLCPeHaOYaw13+bMDXiWTXXEdtm/n3bo2x6MXS4d6envyLS5KXJUqdMFTTTajU9NSbIyJx9ayQy+P4BgiBGEQRcCPM+U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(55112099003)(261026121527099003)(260925021911599003)(56012099006)(260925021311599003)(260925022911599003)(10067099003)(11063799006)(261021123027099003)(261009223027099003)(261021135927099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261021121427099003)(6133799003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ughBuDiYWwGs5A4vy1IIeZvdfZYx3ASZno9w/eRYm7G70FSpWh8qkfPug1Ql?=
 =?us-ascii?Q?NtnIcfhIGQBycnZ/jaRcIRVy219ATWk44XF2sC17MVpEbXQysLDxlkDJmSqV?=
 =?us-ascii?Q?uYAcPPlRCyJ/J42DwPHJUwYluOzwJwHo9qRdxfQ/1epe0lVAe/JJMtYg8ayM?=
 =?us-ascii?Q?+PQ64EzyjgX2mmAjdEwkWFsilQXVxjHkOFMdfN700ThQQzhqnx1NYdztgL5v?=
 =?us-ascii?Q?9XFvcI6F6a5Pk1iHRZ1ZpHPJ27xwy1+Z/HWO25XE//GT2HaU1DWhtjblyHGX?=
 =?us-ascii?Q?kn14wo5Xputs3f9dBnpUY8zkOHMLz/1YUvArPz+hIecVAqA7Dk24n9BxRZ9i?=
 =?us-ascii?Q?LBY2YSEWGtwxerlN2NSUR7vWtovgYQ79tf8byZo2lQ6AP+4y35KvawDlqkJ8?=
 =?us-ascii?Q?gxqe13EDfEc/sE+l0gLNAj0nDBX1VWHeirI9Zt9S6AgDV568mhfknbv++Gm7?=
 =?us-ascii?Q?uBHbkR9mGPln2bwRUMwJDjyWBwznUAYbvBh4wxLkl/Y6GOwxUo+dfb7TWgDw?=
 =?us-ascii?Q?Qt9S/19Pm0rP5p+kML6xmvPi+nXC16BAKswQw74H/yl9Iz3a4VqMdnPP7Njd?=
 =?us-ascii?Q?a5ElSCCQkKGXt9fvBOdUGn7T30hMVU3zI1rBh2musG8J58iZkLqwGijdkln1?=
 =?us-ascii?Q?JNDuQPdmLifpqcUjJol4u+g9reBykEeoNGvPDZ/i8Nf0Qi1effrzegr1QZel?=
 =?us-ascii?Q?M5tdl1x5s1v0hhD6tF0vIZ7Q31rOsfprmHI2BLPbf2sShVIa0uzaowx5NKVZ?=
 =?us-ascii?Q?YIg4hihWXTGoxt2wTeh5K5K6aCmnEMnHvaNriDVvKNk+3F02BXZwBxapfCu6?=
 =?us-ascii?Q?FX905d8QxCwsll6IH18lx7zvW3EW0mS7ZgdI/gja5qWGF/z4977Adz4U+Lup?=
 =?us-ascii?Q?18FII3blESyOGMePAhNfrVJZc9Wb8Rapu4XYaBdcSL+Tuo/Pgl42AmqOxTSm?=
 =?us-ascii?Q?6rxMsOzNrupbQ9cMoo9aMvPF5Pk4vb2sU9b21cPNGlVSDGeCrC7YUlrgn2yS?=
 =?us-ascii?Q?yN3RXkNOclxsVRrQIv/V+OugYDOJa4T4vVR1STHMVKgHCRn5xPcBdeUd9z3E?=
 =?us-ascii?Q?WcsQoghr8f+T8gmjSpixp5/1hTz6CBG9HEA/UpsoEzmeoQGvWWgWfd6saJ9w?=
 =?us-ascii?Q?sU7o1m7obDbTbtgQHoHGj5Yy9+39p6RnCCCLJFKVw/5Uxo6cee4x/nayppVt?=
 =?us-ascii?Q?kZmMnlWpkdQTIvCX8/urhgjjHd8W7+8tZqG++jT9Emy8i9NR4SM/dLbhRAhM?=
 =?us-ascii?Q?8JXkHLYkAa+dJvfO/TF4wd1Zmeu6UFk3395776eU7I04UZr7udc4b/tH3gpC?=
 =?us-ascii?Q?iRpy9fIh/sYIzULhAlFTdyugQWQT3UbfkiNFHzns2Lb1S8j1ZG9aNfIAhSTW?=
 =?us-ascii?Q?3ClgnBPCsKalpI7H89SQWByNlcfU0qH0G7sPQg8/BH3+hiTAWbnctlpwDnXq?=
 =?us-ascii?Q?N3cx/Ig8w92j/WS0sXRrRoGOM706Y2aUt9javifIjjM0ffLp3uuKeUx9N2Zq?=
 =?us-ascii?Q?IkQ5ztNPyu6DgyxFVVWxbzWkDmAvUg1Qhpty2ROI4UCqIpVvlbX/EuBu/0Ch?=
 =?us-ascii?Q?atLRC7GP4UjSk/tX9fmWVAsM4737SvKFLiZ03/1yPDARL24SLcJYkIQEEj+g?=
 =?us-ascii?Q?Os8jL8ov6xNIO/FIiHOPKVLsXnroVdBg+hDiRBi+ULZF5djThHxENrtWpFx5?=
 =?us-ascii?Q?/qYxVNhLRROWHQF6cxg4jT9OnY6YmvpV5OpRyxbytLOoV+733sXeYH68ThwU?=
 =?us-ascii?Q?a8iR25cfgGf0ncLUvWiZnB9re9OcJh8=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44c5c26e-b3de-4414-3da7-08df4fb59fa9
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:15:59.7751
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y/1QNd/NYeL6QlY65IG36gdx+bfsF3fTjbRqdMH2o7CH2Vd8F2T5+0VN+sAzz/RFhwAg5l2D/rycLzj0lmCKWJCZLXO9y7q3gIrROJTQyqw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5272
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 14:16:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25257
Content-Type: text/plain; charset="utf-8"

This series changes two things in the CI test setup.

1. zstd instead of xz for the deployed wic images (patches 1-2)

The wic images were compressed with xz -9 in deploy-cip-core.sh after
the build, and every LAVA job decompresses the image again. Isar now
produces wic.zst images directly (IMAGE_FSTYPES), and the deploy step,
the wic-partitions archive, the reproducible build check and the LAVA
templates use zstd. Decompression is about 4.5 times faster (qemu-arm:
2.2 to 2.8 s with xz, 0.5 s with zstd) for almost the same size
(qemu-amd64 +0.7 %, qemu-arm +0.5 %, qemu-arm64 +7 %). The deploy
script now also fails on missing artifacts instead of passing silently.
The deployed artifacts change from *.wic.xz and *-wic-partitions.tar.xz
to *.wic.zst and *-wic-partitions.tar.zst.

2. A Python generator for the LAVA job definitions (patches 3-9)

submit_lava.sh built the LAVA jobs by editing templates with sed, grep
and envsubst. The templates were not valid YAML, what job a chain of
edits produces was hard to tell without running a test, and errors
only showed up in LAVA. The new scripts/lava_jobs.py replaces the text
editing with Jinja2 (python3-jinja2). It renders one template per kind
of job (tests/templates/jobs), which includes the blocks of the LAVA
actions (blocks/) and the shell commands of the negative tests
(steps/). tests/templates/jobs.yml lists the tests, the targets and the
values that differ per test and target. A variable without a value
stops the generator with an error instead of leaving a placeholder in
the job. The generator parses the rendered job with PyYAML before it
writes it, and is covered by unit tests
(python3 -m unittest discover -s tests/lava_generator), which now run in
CI. The command line of submit_lava.sh is unchanged.
tests/templates/README.md explains how a job is built, with examples
for adding a test.

Jinja2 is used for the composition, because includes, conditions and
parameters of a block replace the sed and grep line counting, and
StrictUndefined catches missing values. The generator uses PyYAML
(python3-yaml) because it is the YAML parser
of the LAVA server and dispatcher (lava_common/yaml.py: yaml_safe_load
and yaml_safe_dump on top of PyYAML's SafeLoader/SafeDumper), so the
jobs are parsed and written the same way LAVA reads them. It needs
python3-yaml and python3-jinja2 in the lavacli image. To publish and
test the new image without replacing the shared image, the image tag is
configurable (LAVACLI_TAG, default "latest"), the image can be built
from a web pipeline with LAVACLI_CONTAINER set, and such a pipeline only
builds the image.

Open points:
- Feedback on the generator design (templates + jobs.yml + small rule
  functions) is welcome before it replaces the old templates.
- The "latest" lavacli image has to be rebuilt with python3-yaml and
  python3-jinja2 before the LAVA test jobs of this series can run.
  submit_lava.sh says so if they are missing.

Changes since v1:
- Drop the test-only patch that pointed CI at a branch image tag.
- secure-boot-mismatch-keys works for every release again (trixie keys,
  bookworm keys on trixie), as in the old script.
- initramfs-crash only runs on qemu-amd64 and corrupts /dev/{{ disk }}5
  instead of /dev/sda5. The file name of the kernel-panic job has the
  target.
- lava_jobs.py reads jobs.yml once, handles empty keys, rejects values
  of the wrong type, exits with code 3 for a test that does not run on
  the target, and is executable.
- submit_lava.sh checks for python3-jinja2 and python3-yaml and says to
  rebuild the lavacli image if they are missing.
- repro-tests.sh writes the compression difference and Not-Reproducible
  to diffoscope_output.txt and still compares the partitions after a
  corrupt archive.
- deploy-cip-core.sh fails if a no-kernel build has no tarball;
  deploy-zstd.yml is not added twice and has its own header.
- A web pipeline for the lavacli container on a branch other than the
  default one with the tag latest now fails with a hint
  (lavacli-container-refused).
- Move "install packages non-interactively" before the generator.
- Reword commit messages, shorten the Dockerfile subject, describe the
  behaviour changes of the generator.
- Restructure doc/README.lava-testing.md and tests/templates/README.md.

Testing:
- Pipeline on an earlier version of this series (lavacli image under a
  branch tag, before the review fixes and the added CI job): all builds
  and all 38 LAVA test jobs passed.
  https://gitlab.com/cip-project/cip-core/isar-cip-core/-/pipelines/3138151=
008
- Unit tests pass at every patch from patch 7 on.

Quirin Gylstorff (10):
  ci: deploy zstd compressed wic images
  scripts/deploy-cip-core: fail on missing artifacts
  ci: make the lavacli image tag configurable
  ci: allow building the lavacli container from a web pipeline
  scripts/Dockerfile.lavacli: add Jinja2 and YAML, pin to trixie
  tests/templates: install packages non-interactively
  scripts: add a Python LAVA job generator with Jinja2 templates
  scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
  doc: describe the LAVA job generator
  tests/templates: do not fail the test for an expected swupdate failure

 .gitlab-ci.yml                                |  61 ++-
 .reproducible-check-ci.yml                    |  16 +-
 doc/README.lava-testing.md                    |  90 +++-
 kas/opt/deploy-zstd.yml                       |  19 +
 scripts/Dockerfile.lavacli                    |   4 +-
 scripts/deploy-cip-core.sh                    |  51 ++-
 scripts/lava_jobs.py                          | 395 ++++++++++++++++++
 scripts/repro-tests.sh                        |  49 ++-
 scripts/submit_lava.sh                        | 227 +---------
 tests/lava_generator/lava_test_helpers.py     |  37 ++
 .../lava_generator/test_lava_branch_names.py  |  64 +++
 tests/lava_generator/test_lava_cli.py         | 210 ++++++++++
 tests/lava_generator/test_lava_core.py        | 284 +++++++++++++
 tests/lava_generator/test_lava_fragments.py   | 126 ++++++
 tests/lava_generator/test_lava_mcom_jobs.py   | 123 ++++++
 tests/lava_generator/test_lava_qemu_jobs.py   | 240 +++++++++++
 tests/lava_generator/test_lava_quoting.py     | 103 +++++
 tests/templates/IEC_template.yml              |  79 ----
 tests/templates/M-COM-x86.yml                 |  54 ---
 tests/templates/README.md                     | 293 +++++++++++++
 tests/templates/blocks/boot/login.yml.j2      |  18 +
 tests/templates/blocks/boot/mcom.yml.j2       |  32 ++
 tests/templates/blocks/boot/qemu.yml.j2       |  22 +
 .../blocks/boot/qemu_noprompt.yml.j2          |  15 +
 .../blocks/command/restart_tpm.yml.j2         |  21 +
 .../templates/blocks/command/start_tpm.yml.j2 |  14 +
 .../deploy/downloads_postprocess.yml.j2       |  25 ++
 .../blocks/deploy/firmware_image.yml.j2       |  14 +
 tests/templates/blocks/deploy/mcom.yml.j2     |  17 +
 tests/templates/blocks/deploy/mcom_swu.yml.j2 |  18 +
 tests/templates/blocks/deploy/swu.yml.j2      |  16 +
 tests/templates/blocks/deploy/tmpfs.yml.j2    |  30 ++
 tests/templates/blocks/header/mcom.yml.j2     |  29 ++
 tests/templates/blocks/header/qemu.yml.j2     |  35 ++
 tests/templates/blocks/test/iec.yml.j2        |  19 +
 tests/templates/blocks/test/monitor.yml.j2    |  17 +
 .../blocks/test/swupdate_apply.yml.j2         |  26 ++
 .../blocks/test/swupdate_check_ustate.yml.j2  |  26 ++
 .../blocks/test/swupdate_inline.yml.j2        |  30 ++
 .../test/swupdate_mcom.yml.j2}                |   8 +-
 tests/templates/jobs.yml                      | 202 +++++++++
 tests/templates/jobs/iec.yml.j2               |  22 +
 tests/templates/jobs/secure_boot.yml.j2       |  25 ++
 .../jobs/secure_boot_negative.yml.j2          |  22 +
 tests/templates/jobs/swupdate.yml.j2          |  50 +++
 tests/templates/jobs/swupdate_negative.yml.j2 |  19 +
 .../secureboot_corrupt_rootfs_steps.yml       |  10 -
 tests/templates/secureboot_negative_test.yml  |  84 ----
 tests/templates/secureboot_template.yml       |  70 ----
 .../secureboot_unsigned_bootloader_steps.yml  |  10 -
 .../secureboot_unsigned_kernel_steps.yml      |  10 -
 .../templates/steps/corrupt_partition.yml.j2  |  11 +
 tests/templates/steps/corrupt_rootfs.yml.j2   |  16 +
 tests/templates/steps/corrupt_swu.yml.j2      |  15 +
 .../steps/corrupt_swu_artifact.yml.j2         |  18 +
 tests/templates/steps/no_postprocess.yml.j2   |  10 +
 tests/templates/steps/same_uuid.yml.j2        |  18 +
 .../steps/unsigned_bootloader.yml.j2          |  16 +
 tests/templates/steps/unsigned_kernel.yml.j2  |  16 +
 .../swupdate_corrupt_swu_artifact_steps.yml   |  12 -
 .../templates/swupdate_corrupt_swu_steps.yml  |   9 -
 tests/templates/swupdate_negative_test.yml    |  94 -----
 .../swupdate_reboot_without_confirm.yml       |  48 ---
 tests/templates/swupdate_same_uuid_steps.yml  |  12 -
 tests/templates/swupdate_template.yml         | 135 ------
 65 files changed, 3019 insertions(+), 892 deletions(-)
 create mode 100644 kas/opt/deploy-zstd.yml
 create mode 100755 scripts/lava_jobs.py
 create mode 100644 tests/lava_generator/lava_test_helpers.py
 create mode 100644 tests/lava_generator/test_lava_branch_names.py
 create mode 100644 tests/lava_generator/test_lava_cli.py
 create mode 100644 tests/lava_generator/test_lava_core.py
 create mode 100644 tests/lava_generator/test_lava_fragments.py
 create mode 100644 tests/lava_generator/test_lava_mcom_jobs.py
 create mode 100644 tests/lava_generator/test_lava_qemu_jobs.py
 create mode 100644 tests/lava_generator/test_lava_quoting.py
 delete mode 100644 tests/templates/IEC_template.yml
 delete mode 100644 tests/templates/M-COM-x86.yml
 create mode 100644 tests/templates/README.md
 create mode 100644 tests/templates/blocks/boot/login.yml.j2
 create mode 100644 tests/templates/blocks/boot/mcom.yml.j2
 create mode 100644 tests/templates/blocks/boot/qemu.yml.j2
 create mode 100644 tests/templates/blocks/boot/qemu_noprompt.yml.j2
 create mode 100644 tests/templates/blocks/command/restart_tpm.yml.j2
 create mode 100644 tests/templates/blocks/command/start_tpm.yml.j2
 create mode 100644 tests/templates/blocks/deploy/downloads_postprocess.yml=
.j2
 create mode 100644 tests/templates/blocks/deploy/firmware_image.yml.j2
 create mode 100644 tests/templates/blocks/deploy/mcom.yml.j2
 create mode 100644 tests/templates/blocks/deploy/mcom_swu.yml.j2
 create mode 100644 tests/templates/blocks/deploy/swu.yml.j2
 create mode 100644 tests/templates/blocks/deploy/tmpfs.yml.j2
 create mode 100644 tests/templates/blocks/header/mcom.yml.j2
 create mode 100644 tests/templates/blocks/header/qemu.yml.j2
 create mode 100644 tests/templates/blocks/test/iec.yml.j2
 create mode 100644 tests/templates/blocks/test/monitor.yml.j2
 create mode 100644 tests/templates/blocks/test/swupdate_apply.yml.j2
 create mode 100644 tests/templates/blocks/test/swupdate_check_ustate.yml.j=
2
 create mode 100644 tests/templates/blocks/test/swupdate_inline.yml.j2
 rename tests/templates/{swupdate-test-action-M-COM.yml =3D> blocks/test/sw=
update_mcom.yml.j2} (80%)
 create mode 100644 tests/templates/jobs.yml
 create mode 100644 tests/templates/jobs/iec.yml.j2
 create mode 100644 tests/templates/jobs/secure_boot.yml.j2
 create mode 100644 tests/templates/jobs/secure_boot_negative.yml.j2
 create mode 100644 tests/templates/jobs/swupdate.yml.j2
 create mode 100644 tests/templates/jobs/swupdate_negative.yml.j2
 delete mode 100644 tests/templates/secureboot_corrupt_rootfs_steps.yml
 delete mode 100644 tests/templates/secureboot_negative_test.yml
 delete mode 100644 tests/templates/secureboot_template.yml
 delete mode 100644 tests/templates/secureboot_unsigned_bootloader_steps.ym=
l
 delete mode 100644 tests/templates/secureboot_unsigned_kernel_steps.yml
 create mode 100644 tests/templates/steps/corrupt_partition.yml.j2
 create mode 100644 tests/templates/steps/corrupt_rootfs.yml.j2
 create mode 100644 tests/templates/steps/corrupt_swu.yml.j2
 create mode 100644 tests/templates/steps/corrupt_swu_artifact.yml.j2
 create mode 100644 tests/templates/steps/no_postprocess.yml.j2
 create mode 100644 tests/templates/steps/same_uuid.yml.j2
 create mode 100644 tests/templates/steps/unsigned_bootloader.yml.j2
 create mode 100644 tests/templates/steps/unsigned_kernel.yml.j2
 delete mode 100644 tests/templates/swupdate_corrupt_swu_artifact_steps.yml
 delete mode 100644 tests/templates/swupdate_corrupt_swu_steps.yml
 delete mode 100644 tests/templates/swupdate_negative_test.yml
 delete mode 100644 tests/templates/swupdate_reboot_without_confirm.yml
 delete mode 100644 tests/templates/swupdate_same_uuid_steps.yml
 delete mode 100644 tests/templates/swupdate_template.yml

--=20
2.56.0

