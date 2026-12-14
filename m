Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75811.1797257582023887104
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:13:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=uGZdZj2U;
 spf=pass (domain: siemens.com, ip: 52.101.66.19, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PATY741ojv9GQGTScI3Rha0edZgu/qzpY5PdL6K/5OFskeLDay50dHPPwv1/6O/va9vQsUsQUKU0QGprwKPnjxeDdr8VQ3Hc31Op+jiMSpjOHOzcaziKzRAtDqJw2+XLiBPwy661+97Xx0/9P+W3cp/paWTjVM1/QIiu8vu87gYzgCx3mAwqZ1a9zsr7ov39l2cIMwqw00Lza6DpOViDI649GiNzv3x9/fnLNMtXifXhPaQRAjOMDkUtZKNZD2qvW0+waEju6qBXJzaKEComplQ8LTkRzZiVzrOysz0uCF/oKbztHA0JVgymxlFb5Erw+YHS0gYpkMJJs0k47/F3+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQ92x6YjCv+cbUmRnBditzKLwzJ/TLNe9VCiz8sJ4s8=;
 b=kfoGkzkqTvtouu0Oa8GqIZlk9b36R1pBpa5/0i3mXj1YyI0VEgR5Agn4QiecOpQbm88nk1RtnmU0z3eyT0WERuHeAoCTsWxt8zFbwZGXaPYOnF5sb7GhxS6Ohl9t/QAmNugVU8j2PPLvQd6tDvVFFraHoXptoU5OKk31URsqECq3s/X/Y+iOVXp+gi9Rtyga2BKiUWuJ5u2TKdQRux8LZaWmnNMNTF9J5GCsXzJ1+z3CqZJZEqOsY1ZnWrq/gwCsZgIRnzCV0kQ5gbnS8sMFOlcDDpmIzyAInkP70hgsOtNjpLhwfNONPSTevSuONxyq1TxUULaG43I9yPGgJT6voQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQ92x6YjCv+cbUmRnBditzKLwzJ/TLNe9VCiz8sJ4s8=;
 b=uGZdZj2UVJJkcLd+0y/SXwS08dUVR2d5OGDAzlsTWb8xtZEXke7lqcTuFK6TQRVL2VW7szEBnwqSEBkTlaaR4bKdXe37zXwozKtBnpGHQJnrUJa9DiKJwrwcm8qZgpltOZ5zz442yZRwXYHfCDTsnZaoX1tMRVL0mNtsgi0HuLGJqAuu8P0NSxgR2lEWs2OPivKm+InED1j3j6KxWdOdTGYg5oW2DS0M7z2WsB6dyGSTgneUfr16x980iUS7DjXz+VaWXJhgwtPYspcRtphDyXgG5CB2cos7tVBWxkEr/CJ7O4CXGiSkw9Yb9+tgGq7UKnkRgvtP+owGIRrzPyHHtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by DU0PR10MB5802.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:12:55 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:12:55 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 0/9] zstd wic images and a Python LAVA job generator
Date: Mon, 14 Dec 2026 15:12:37 +0100
Message-ID: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|DU0PR10MB5802:EE_
X-MS-PublicTrafficType: Email
client-request-id: aa0b31a8-7f4a-466c-b031-b69781731c39
request-id: 7a6b96b5-cb35-432d-e882-08df59ec58ef
X-MS-Office365-Filtering-Correlation-Id: 7a6b96b5-cb35-432d-e882-08df59ec58ef
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|55112099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021135927099003|261021123027099003|261022105027099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 9pNHYoXjfTRugoUlDsV5xbdwNVbxBhaqtuMx6/NWzSkZ9ywaDjFOSuCH9FLsWJWQQYGtCsU2EyZbyK8gBrXOmjgC/RUx9CMZWdX7cP+Eq/YY1ze3TIQJrHnl9P4TC+RoWl8PO+igj5qM+zoaqWLq57/xOmGikc3aDSCp1IEw5YzmmfEVlCCF236XTpHlz6BfyeAPwocoZ5Xl4x1ebeKoRr1RXDqoocoknwWF64k/xs5OWeiL381C9S2QndBCsQ0I6FTg6OnKc5+4QtvRoG6Fz/kIyLSR2ahb0Ug7iNmyhwo9xV1OoWBHE72fhv65dAPGghPOrXCEbCs8+tEGXE8C911St5la4xeCgnUwa/tm0q9Krh8munr13/tVUqD61/lohPRwVUyPwyQ9llqqGxO5FX0VfksP4Bwu+VM6r6NISpGfUOTvVUFVS8sPvkei9mlF7QZ5w0zrXstu3ziHQdqgzq6j0iM09oaEPNR3wUk3QFLk2uvKfpQLBsPxGVvLzrDSCVdB6Rv0jvsuqnS0jNWCpAqobDy0UQSqJ/x685v+25BrysF5+Cp6OtER7G++ZJDYgw0uQA4F7oxjmiPDv08nv++3mDNG0t+Cmg/cfS2D+iW4ZSPx3/vaqxojnyUIA7qdiUCuHuY+W0gaqF/3QhOu/9ML54wYIDPJY9skEibYUoA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(55112099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021123027099003)(261022105027099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KOUWPbA8jiEcZWnW1VC4rEO616AZNzCy4Hm/NgXt9Ti84/r3zaC5qmmfcrUq?=
 =?us-ascii?Q?w7bNPCE6WeNyBJ78g3wz0fK9s8mwi05kUeiX9DMNZYReZzv4DRtN1az3TKoM?=
 =?us-ascii?Q?W7+0AFPLllvskF1c4w1I8esWCzSQZDckrp6m5j7lioJrDDGg51NvW4YrKvGU?=
 =?us-ascii?Q?vrudb5Ld/227qzVEQ+cBNlUHBPjGjus8PILGS5BzxC6AI5KFJYpn522HpK7X?=
 =?us-ascii?Q?U5NoQXZJqQMNchCKjiQQvlswhhklNZYb2aIyqmeQSbHZs0SPaDvaWuKjt3zr?=
 =?us-ascii?Q?VZ79SJj31c/o6KzwFLWAmlU7LYuaDFisEvNBL4b2/lZuKyAsIkWCu832I0T5?=
 =?us-ascii?Q?TNGHslb9XFgVwGxyRqnHpg5F6WsEpJ+D2WWpq1T8NwUSjW9GxoLvzrDq3oQv?=
 =?us-ascii?Q?oOpWTlsJcMaaZfWskFLbMcghF4eN7GQfL72nd1115h6kfv/9F5C3t5EmbgbJ?=
 =?us-ascii?Q?aVI50yl9fdAO2GqjglpCDFIGNrFw152kfUrjL7nSJlLx1ZlGPu7ju157BdmN?=
 =?us-ascii?Q?Lm1+MAVXJHxNso0Mt9DQU7Z45fm0svjgMoNJ2WZwOTy1g5tOs/pN/keGAC0d?=
 =?us-ascii?Q?ylJJKFVu186ROj9SsOpW84uvz7Qv4qqEwiDaAtYaXUTGHOoS5xdC8TsIFFYD?=
 =?us-ascii?Q?KQh3vXtJCddqRMinqbP+vMs5AqUDZ8t8Q4tR+GjCZQWfLMIFt+6G/RPhFMM9?=
 =?us-ascii?Q?TeeykL7U/KOMkXd19xxjiq1JCMsFjlbHLcrPyfgcBq3qrf5Ume4BlRrBK81x?=
 =?us-ascii?Q?KFQg3srkIvdIOLvSPPee4qlDpdYlGzOrP0i5k2ersgGGinzjDWkwWSstZnoj?=
 =?us-ascii?Q?7VR2rIiHGcf4j+49k+JB/K2j2q0823HD+6pcfY/737l/0AIQukDLmZBcrbwz?=
 =?us-ascii?Q?CbT4oE4BIk3dWaCgMRet0m+bIc+ZThD0x08uj9mDIDigGC4z762NBBQAS8mP?=
 =?us-ascii?Q?3bW+gUOx9hPMFW9zQKSWCDnGOSvH0TEHIrb4ntko0+27AErUT2mxdNmlwaLe?=
 =?us-ascii?Q?Dobhi/c04XfIWuj9WFWk/6spRvLZHDNcYT5MEEQtaEiieBeQiXvc7spfi9up?=
 =?us-ascii?Q?OFTgKKqWMEKKVDNzzT0eHkRh4T31dlVMmAVvSrRxcYCFoKoRZAV/69hbrvdJ?=
 =?us-ascii?Q?SODhNM+SJVHKQkN2DYjCSZfxvduukiuMQdWkbbJ8W7uofGwq3cMYcymujtVx?=
 =?us-ascii?Q?IQdzGI9t1nipPWOTBvfx7+bBFQe/Uyc7r61Xt5poyJFfTgL2O8lYras/4leY?=
 =?us-ascii?Q?TS0YOqHFzPd06BAZLOEjKhDfgam7OWk9oyKw4jqHJqzDho3ebuWexeF9bm6x?=
 =?us-ascii?Q?BiFBrVjYWKnySf8eQV6LqVGVeQRKggwomFZYlQfkJWrAeqNlKMcppikt+yme?=
 =?us-ascii?Q?lCVGRpf4iuW+YRfnBKFQPZLgmcNRAqpy1Z5nVx+vbo6l9cHCd6EBeVyWeQSc?=
 =?us-ascii?Q?Oa1eQJZjwuf2meCRmkAtb+rKweUxpE8DrF+a1QatZ4FXmTK0EhMwhEl+k4S5?=
 =?us-ascii?Q?dic/SPRYE5nTfbVQZSKyGHy8CaZPf4zf4bC8QrQDgVMP/Wc28+yZbrnO4Z3R?=
 =?us-ascii?Q?7Rwi5ofGjh7/dWQN7ssWmw5mnOnmfbp+iz4VV7JBJGIhtqd35Jgtvts9Nf9e?=
 =?us-ascii?Q?vbjuMlEocJNzByguVkQQEKZSYPYmEMuOa7GNFxBa9mbWUxO2xGs7qP6nAw28?=
 =?us-ascii?Q?mpXQ49Kx5+SrHwBHbM8/C2dRpo2enhxvf6b4EtXFJknQm1f4mKsrAWMUE4Kt?=
 =?us-ascii?Q?kOkpds+1AcGaPv9aXR0kS9W5mJUnHBQ=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a6b96b5-cb35-432d-e882-08df59ec58ef
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:55.2004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CKUx4s654YeFB4IY52E1CzCuWUFnyE/nwvImgaFjNPDdDfAQxlZYCZKtagIGguCsQbRuh4fJo+o8enfjjosAtXDy0rvQZhkOV20agzZEOP8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5802
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:13:08 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25376
Content-Type: text/plain; charset="utf-8"

This series changes two things in the CI test setup.

1. zstd instead of xz for the deployed wic images (patches 1-2)

The wic images were compressed with xz -9 in deploy-cip-core.sh after
the build, and every LAVA job decompresses the image again. The deploy
step now compresses the wic image with zstd, and the wic-partitions
archive, the reproducible build check and the LAVA templates use zstd as
well. Decompression is about 4.5 times faster (qemu-arm: 2.2 to 2.8 s
with xz, 0.5 s with zstd). The deploy script now also fails on missing
artifacts instead of passing silently.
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
StrictUndefined catches missing values.

To publish and test the new image without replacing the shared image, the i=
mage tag is
configurable (LAVACLI_IMAGE and LAVACLI_TAG, default
$CI_REGISTRY_IMAGE/lavacli:latest).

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
  https://gitlab.com/cip-project/cip-core/isar-cip-core/-/pipelines/3194767=
392
- Unit tests pass at every patch from patch 7 on.
Quirin Gylstorff (9):
  scripts/deploy-cip-core: fail on missing artifacts
  ci: deploy zstd compressed wic images
  ci: make the lavacli image configurable
  ci: allow building the lavacli container from a web pipeline
  scripts/Dockerfile.lavacli: add Jinja2 and YAML
  tests/templates: do not fail the test for an expected swupdate failure
  scripts: add a Python LAVA job generator with Jinja2 templates
  scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
  doc: describe the LAVA job generator

 .gitlab-ci.yml                                |  63 ++-
 .reproducible-check-ci.yml                    |  14 +-
 doc/README.lava-testing.md                    |  90 +++-
 scripts/Dockerfile.lavacli                    |   2 +-
 scripts/deploy-cip-core.sh                    |  52 ++-
 scripts/lava_jobs.py                          | 395 ++++++++++++++++++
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
 63 files changed, 2965 insertions(+), 877 deletions(-)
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

