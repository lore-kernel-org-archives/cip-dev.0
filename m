Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.38])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52072.1797867281833386049
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=XW00kJX/;
 spf=pass (domain: siemens.com, ip: 52.101.72.38, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbVHy7K5MhV+Wjg+CmuqUmvDocQGjt5UM2TLnngO4ak0vaFja/oYr1myIS4Rbwb9ROeDYxp4CvvDOnj0rwBZFHWwG6vMxtUrL1amGGQNAUum6BkK8PTHx8HzFR1DIjn4xUhTGBhO8uRi0x6qsc2agdNK89A9/ANWXL7XvrQyXrWyOjABZPnZbWIoyldMqaTMgpY74SKYqHhxrkoY4LB7VmTNaWMNmzuTVS63/AHA0gJBXRtZlUO+iXeW0bD9xA8QlF8sTpqK/fI2nv+PL+pM5m9/ThXVfZmcvWT0g3PNfuI4HCepLCTcsTRRGHY1tGH6gsmZvJ6UYG0yzF2lv8dpyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPT7wfbu4yrzRue9Gtvv+CNS/SUK1UyUtbrM/++7GQQ=;
 b=LNiR3ftB8HblWwvzBejMaiYlNESwE2OHwVWiTarj0zn38CpbTnvjCn6UZg9d9FizFg2u/NnV3Dc1tvc14z2xImv19SyA0/blCDolXrcgWN6admIQl/O0oitxRosYJE3033dBgvymmennqNJelLmarlbM+h6iKJYPuO2ttS15oNC2ox162Oh4fq/lpnkegb1GzSp1CmUTLsVJa7XSB9J2Yly/3OdTiIx9EcBC9YH82ff0e7gXfLAWpfkHvTbugNUK18OEfwLkPleo5MJRw4tFnz3LX5qDh/NIdbsDOBClYTw2yT2S6hkLCHgug+d4vDE+ikHcRObZe0DTvLEgtFh6Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iPT7wfbu4yrzRue9Gtvv+CNS/SUK1UyUtbrM/++7GQQ=;
 b=XW00kJX/37O9nPPKqmsPXH5dqWtO/+ips403BbZO/LmkMXikoRzN5Aevzh0p5U5GQ9TgmEbYD3GK5XW3ZRXIMJ39dYWfNPr62EBQWfeot5+SbQ4LJ00qZvPTzNCgSP5fiPJEueL3xElVY5ER+70bW6oWAYrY0+tEwtU4NBjKqpmMHg9re0F+GwLJtc/JG6b4oAvqvULkZKGm8j9JA8z1niKA6U8bNHS+IxWY8lZYL/u5AuKKk/dMbeuSoNwp73SMHFZwdIupKlwy3InweCy+YVc4+g5Yne7EnIAsT6SnPVp/GpdmeMlwfNpV1256ObMOuJOE78n5zv6fVfs/Wo6cCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6690.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:38 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:38 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 0/7] Add a Python LAVA job
Date: Mon, 21 Dec 2026 16:34:24 +0100
Message-ID: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB9PR10MB6690:EE_
X-MS-PublicTrafficType: Email
client-request-id: 88e32ece-78da-4080-b1a8-245f67162904
request-id: 0c6af043-5f63-4275-7d96-08df5f77ec4e
X-MS-Office365-Filtering-Correlation-Id: 0c6af043-5f63-4275-7d96-08df5f77ec4e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|261021135927099003|261021121427099003|261021123027099003|3023799007|18002099003|55112099003|260925022911599003|56012099006|260925021311599003|260925021911599003|261022115727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qsgShofm+XV+i1o6LZafv8qxxS7XlNn2ob2Dl0nOUDA8ce5I13oPfm0I77eXecJZWhySzZD7IeI5hy1N1azccsj+a+cH8dKOCitjyxOrhEgDzCK9FI2Xj/5z42Eo8cW2Lffjb6OqOyqjxwOHUvcy7sSE6NUyVMNxKLy0XRyzHLvEHMrGThXLnmcZMn6Fi+B+9BkHypmgGsYkFpsNsDsTTi+ZFUf+ZczI2In1qr+SFgpGxdFHwsDW/eDJvoKRETG1/tciNykeJo0NYEgD/xSoXR7QuhCQmJ9T/gAWuGbQ0WBAj02kpJJk23Yw/q4BWrvXv6d4b+VCctSTGlPTVkRQEZqC5lvD/Vwq/J0tY7wG5WN083yP5BXAWMdpjJRPDLqwtV7tbAYZl5jFntbYkNmRHzloW51DPq7KcGx2SgTFQEvCv94VopNNe1lxAYDsinFtqRiJFiQVcHRTD5g1/kpC1qckLJGleZFR43poaMJUHk6PR1xLuAH96OXxAwP1bJycyfVkXqAJH/17WVszqQftrsjYLvljmRuyXLvB4ddG+UxEdLua+YWMagVkvU4NqGUS+2gl9Ik4PveVP0TL9EqaA8OOWgiYq1EgMJhGI5xl2sPkErd0l389CRBBNaDYLZDm
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261021135927099003)(261021121427099003)(261021123027099003)(3023799007)(18002099003)(55112099003)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(261022115727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ge+H3P2nWxbqBP7ceArs0PF6RHtCe6hMMCO3CAzkqT8reQsD4T1349lnouZ5?=
 =?us-ascii?Q?9KAApiQQSxwG/Pb3G6aEXM4vogjQCovegkyRzuumLvhUcGjxMV6g3zDaOLBw?=
 =?us-ascii?Q?D4NhZALQBuzvgw4+yAlqje7ONl/GM87zRYY9+7jRSa2nxprasqj/j7sdaJMW?=
 =?us-ascii?Q?GBrNpvC3ea9FH34/cT3Iwp+t0oP+4LyWv8ERz/He7abxmIEZJn3lnDK+0maI?=
 =?us-ascii?Q?6kLtDgkVE+F2Crq4FCR86xVHvD5z0++ihQTaaRJ2k+mS3Yci5ws7j1ViMao2?=
 =?us-ascii?Q?77QfMOK/s7iSYJe1SeqajghLGf/EkQIm7iEf8ydx50mNkE5w9qurLIyQ/Xly?=
 =?us-ascii?Q?Gq8mApI9fNDrGdwXQFxlYCrD1qNy1QtxJ79IzW6mBD9MM0tt8CtgcQ5cNYy6?=
 =?us-ascii?Q?XvZUMhu0JXp7CS4ITnCMVQoD7YbeOu92XoGU+2aAe/WosMt3lUShiRzE0dwl?=
 =?us-ascii?Q?JCppl1NqoAizluXlEP3frAHqMy0tnf4ZgO9OK/f4HgNvOKfH7OGlTBaqQxOM?=
 =?us-ascii?Q?EkoYs1sypZ29HAgpGmwGauh5VgVHQ5SyoeROFAymquBgcq63JOf2EsMh/QaJ?=
 =?us-ascii?Q?hOTwbNkTUEuAKr77UGMFLWpEyrnQKsUMhXnmGlgNJ3uy9k6GsWkK5Y87jTy+?=
 =?us-ascii?Q?T0mA3O0lJMqz+2udmcZc8RKXH3xfnOSzN5QGLElgnsNBFX34LPhVp/i2UdXp?=
 =?us-ascii?Q?Jk3t1MdnV/bqgrAGUH51dMNfGny9T0G6FW+tqHrGDI+82V7ub8XdpZmAci2Y?=
 =?us-ascii?Q?mgEHYeYtae9K1x9Wf7RWGX6J63MmMtWOW85ZMZJGUN0I4MBkd/omwxZTGwMF?=
 =?us-ascii?Q?CoCwmCOJP1Y4w5vi4sQOWmfLJOhesk9B1D+GEyFqzgMVWNP47wBMLfq0zDjH?=
 =?us-ascii?Q?liYbVtDPZXVJvbC9UpmGL/RDE4z39apOvypBSL85rHS/zx0Bd26N2ZlQP8DA?=
 =?us-ascii?Q?1XDLW+euhhDqd7oHF/21XGHbbW6xoHHiL43r5tpEhxtPoFEJSMWRDVbpX+s3?=
 =?us-ascii?Q?Gt0NV9//DpY6F2Ow96bvsMYHSKiNjeR9LkH/0A52rtEPyR4aH+0AjgkZlau0?=
 =?us-ascii?Q?Xn0PCreEKrhZNArh0W3d4wtVweXwpub+PcM8FHhPD44Zkw8OFDgzUsGWhtTA?=
 =?us-ascii?Q?t+ry5+RYX+QFdZcisVohoTf60JzoQC6WSPWCQrLYxv+Gkrj6eODQvhDM3AsE?=
 =?us-ascii?Q?ayw2w3urVIafKBmiZGETkrV6zJKnaRPOYZnbH6io/fIPSLNVJlfSBQNnosCZ?=
 =?us-ascii?Q?9zITWIpBXYG8ZDX0tZJm3voyF8UEJk0lyPtECFO/zIaugTkNh8fkqwVC4zOV?=
 =?us-ascii?Q?NdyJsYzrUw4jfqKIMYp6yzg65nnvG95ApoD+ezU+VvXNbBIVs+zKbnO0fNRx?=
 =?us-ascii?Q?reYIq0LQH77AHdepvaz48WdhnsDdfFGuqBGvqeOqIrZYnaKhgqw+5KOMvpw5?=
 =?us-ascii?Q?RXAbFARk8dEpEbQQVyf/jlKPZyqpdXCV9Omi5DkGMMTXc5tUA73KLDVDfJdF?=
 =?us-ascii?Q?PbxGKbfh8fwnwPNX8UIF16IB2/cE91cs7sDjwVp3CmZQk2RATMe9kVR+deC6?=
 =?us-ascii?Q?+dKbcNcFpd68ygAW6sMgBrWEje7uaKGdLpLsMRegtoj8HJ06RZrNQv4C2oEm?=
 =?us-ascii?Q?PSnc0xEaX217G9Q4/By9/mLvoGUv0D2jOwzO4ehOrZSYKHP5Wjrj7OmiDfVB?=
 =?us-ascii?Q?hkQykqrjhDNEuPvY4quUZDy0duDzARem04o75HDiQrNBNN4EFnF14o1Dneu/?=
 =?us-ascii?Q?0h8Ld2HyvTmOkOmeMKhs4bucWuCEqAY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c6af043-5f63-4275-7d96-08df5f77ec4e
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:38.1347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bocj1w7wBHWHh9prQkWITXyQnpBzW46EgrIoTw7g3y7AMXuQ+xpb2qH6Jvu+5ULpNacdkVEquSwDIS5RBnVm2D6D4bn/JEb93OhR1Ia6XXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6690
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25452
Content-Type: text/plain; charset="utf-8"

submit_lava.sh built the LAVA jobs by editing templates with sed, grep
and envsubst. The templates were not valid YAML, what job a chain of
edits produces was hard to tell without running a test, and errors
only showed up in LAVA. The new scripts/lava_jobs.py replaces the text
editing with Jinja2 (python3-jinja2).

Changes since v3:
- Drop patches 1-3 and 6 as already merged
- rebase on top of origin/next
- move common rules to a template
- correctly evaluate the test errors in submit_lava.sh
- shorten the CI comments
- drop redundant changes in reporducible-check-ci.yml
- describe the lava-job-generator-tests CI job

Changes since v2:
- Compress the wic image with zstd in deploy-cip-core.sh instead of
  building a wic.zst with Isar. Drop kas/opt/deploy-zstd.yml and the
  IMAGE_FSTYPES changes. Drop the image size comparison, it was measured
  with the Isar-built wic.zst.
- Make the lavacli image path configurable (LAVACLI_IMAGE) in addition
  to the tag, so an image can be built, pushed and tested independently
  of mainline.
- Only a web pipeline with LAVACLI_CONTAINER set skips the builds and
  tests. A scheduled pipeline with LAVACLI_CONTAINER builds the image and
  runs the builds and tests as usual.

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
  https://gitlab.com/cip-project/cip-core/isar-cip-core/-/pipelines/3228019=
039


Quirin Gylstorff (7):
  ci: share the common job rules in templates
  scripts/submit_lava.sh: evaluate the test errors correctly
  ci: allow building the lavacli container from a web pipeline
  scripts/Dockerfile.lavacli: add Jinja2 and YAML
  scripts: add a Python LAVA job generator with Jinja2 templates
  scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
  doc: describe the LAVA job generator

 .gitlab-ci.yml                                |  88 ++--
 doc/README.lava-testing.md                    |  90 +++-
 scripts/Dockerfile.lavacli                    |   2 +-
 scripts/lava_jobs.py                          | 395 ++++++++++++++++++
 scripts/submit_lava.sh                        | 232 ++--------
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
 61 files changed, 2929 insertions(+), 877 deletions(-)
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
2.56.1

