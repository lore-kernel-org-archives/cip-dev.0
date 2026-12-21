Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52382.1797867287047642195
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=jz+kWyGo;
 spf=pass (domain: siemens.com, ip: 52.101.72.18, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bQPxeO4BfB+1w+lkcJFNiCmHKEP2/wQTkTcBgFQJ4crD4A2RlnjEb3yF9DkT5CtIqdeq1gURCewvuohR/Eo1QQC5jsAkrY3QatfwzvMsFqkqEu/qf8qElzfsEsGT9Vb29EEew7kOf9Ncu2d7TalStmHI3N+oFkXPi8Ir/PCqF5tWnT+yEjZQ2igYHoL2UDuv6cTM9ZrJ5VE5xsiZf5Jv/EpIdtldrGKvyCpSF4ws3jjQWg8DYyHaECO3nKl94QTmh0Ek1PgyNhKV08ojtrrD+B4reiUHVpgOW9kFAn0p6wgLcmAJXq3aOda91gDvNGtmDyOr+Hn7gPnieTwxi3W36w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ihu7RfwG2G2jf7X7/okqUu0w3qDJ2VLHWL+AkH2Tyck=;
 b=ellt3gCZXuzdkoRjTpjohc9L6E93xhv/15nwDvK4Ihi8ktIPwmElabCf2sn+Qdgpi1ybp7So4RyNnltySGxjrQb2YwaRVqweCpDVMoVbfQIHEI3eD8mxi2yT/SQGXPbt6Q7hyIp4H/XJfZvkco+dotZkhN6cNvHNk6C+GyDqnzSMSMtTN4sZHVgLIV8gtZiHw89gRSmkVhQNl7nAmj9T2bBXHL8a3FibRndJGXECpbL0IhDn2/6kBgw6wzVlCaiqpWG7Jr6XPYwKoh7WZx4cQ/nPlNm+5P4Y4y/m+CSvqwpfgkWTMJ5036cRUBZ5/YCnTrwv0xAxQVWKUv4ZH+Ow3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ihu7RfwG2G2jf7X7/okqUu0w3qDJ2VLHWL+AkH2Tyck=;
 b=jz+kWyGo0n0ROQxrQaRXIn4FWcRtG21F0y/Mk5WkqHWq/9fCbXRZIP/xdiyDFd43iZVWyLkreDKOYdzegI/7BYCci+RIiHU3Im3zR6KVk0F3J5JpRTnAOHSaaZ2KL/NMNZLX8J2eJiTLih7D0iBKa1giYRmXaUyMlViQ91LXFG8CQYI7kA/6Rv34mbIFFpfin2vZ3jDFkCFUtj9JeYmmAA5Eeagm/kS8dALny9vVgrnO73X6dCqVO7IvX6hie0loGVGJlj61k19ZNMoZX+/0vsWj6jUk/i7p8lEZGnvWXypTfcBoKHjgMMIoQ0eoGcQ/9rB1jicWPT19P5s+abmksA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6316.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:43 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:41 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 5/7] scripts: add a Python LAVA job generator with Jinja2 templates
Date: Mon, 21 Dec 2026 16:34:29 +0100
Message-ID: <20261221153431.905532-6-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB9PR10MB6316:EE_
X-MS-PublicTrafficType: Email
client-request-id: cb0d51d3-9daa-4035-a83c-f1ef7c5f4381
request-id: a6e7d02c-5907-4274-9812-08df5f77ee18
X-MS-Office365-Filtering-Correlation-Id: a6e7d02c-5907-4274-9812-08df5f77ee18
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261021130227099003|261021121427099003|261021133027099003|261021135927099003|261009221227099003|261009223027099003|261021123027099003|10067099003|3023799007|260925022911599003|260925021311599003|260925021911599003|13003099007|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026130827099003|261026121527099003|261026135527099003|261102123227099003|261026140227099003|11063799006|5023799004|56012099006|6133799003|9063799003|29003799003|12006099003|25016099003|22082099003|18002099003|55112099003|20052099010;
X-Microsoft-Antispam-Message-Info: JEmxcal2uUAHwxU3WtmIJmM0YQAXrinzB96sxWHT8seylNOLMnEssH9fVgiyoEJCVrDpPCBaceis9B+vWRMOmwYsIURcyW/g9k4vsYYzMX+geCkuqf3D+k02//Xc63S8ZR82uzAxJAhuuiKrDY2c8aqgT7KB/Wv/lu7YiCDiLz+1bOg6EyJwlefilp2esMDd7CnSj7LugjVJhFqK6eqyASceetIibS91FbH75QYDXkte5dmPJKGtKhzAiqefZGP25Wdj7CvOqQWQC+N101alMUT8URyOw9rYNVHdVUQNaXkdB18JONIaCHha7YsbSuDloZn1NiL1cjEihEEpoCg/KfRdOAWqEs7s4eaEkQcnFDnBWtlCNa13luz47oIerIlGhYTtC4yPlrmZHnD7MJayFi8aQ7LbBDu607563XojoFI7Xr7ErfiS35xiQrmYgB72eBsg3AL5KAoPQ3SeiWe/mvDKle/sreL3DSDGgnBtssoYVql8/xZGaW8OBUDbow6o5bnfzf7zScM094VQ5aK6og+WuOYwTCJdSmbZK6swJZ6GebwBqNYw238FVJ2nC2Uh99wU36s9mzvrBykaS+wg04KePMYdXUy6n/R1PJz1mnM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021130227099003)(261021121427099003)(261021133027099003)(261021135927099003)(261009221227099003)(261009223027099003)(261021123027099003)(10067099003)(3023799007)(260925022911599003)(260925021311599003)(260925021911599003)(13003099007)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026130827099003)(261026121527099003)(261026135527099003)(261102123227099003)(261026140227099003)(11063799006)(5023799004)(56012099006)(6133799003)(9063799003)(29003799003)(12006099003)(25016099003)(22082099003)(18002099003)(55112099003)(20052099010);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ceS+dH+xGrqtW3jPqsH9oEw7ko85wiKIDiH5t0hV0J9QasnTFefoDJc0Xbcc?=
 =?us-ascii?Q?7NibPJ87rUfW2op91VLrQ2IQoYfiJxWr6iCMeES3xARJHGOb4tgVYEGv33Wd?=
 =?us-ascii?Q?vrGaTSofqHW86ATfBI486vfDsuzBKREAUIEu08fG2M2sfjxtFQObptzZDJY3?=
 =?us-ascii?Q?agZpW0R3bilirzAtgbbgi//EZJYHpAQEMNnVunKGHfewSDxANF2fqR5Wcxyu?=
 =?us-ascii?Q?rpgiMDZI51+06iW1N0dBnV8CNxwPouN7eHiZokxmXrxx1yIOi2IiDs1+Mc1M?=
 =?us-ascii?Q?GUsKOmXI3Ks2xyH6U3PXMGymgjzXAvRMKkU5VXQwExNQSeQNkzbGKlvRhDPu?=
 =?us-ascii?Q?Y9HV+119o7D2SpE0S1wAiopMKksejYzKsbiiIL1P18bc97Exylh1aXf0aAcT?=
 =?us-ascii?Q?aG0QDelbsBtU6fmpzrS1EK4Pe3nw0XYDBiidMnq38mM2B+WrshZN2qtyzR/g?=
 =?us-ascii?Q?wv5VrJg0VgzaoFUyq30qDaeSb3uEQxEW5XmBu4uCfsPfIn1bZwUxkmc8jbbL?=
 =?us-ascii?Q?pEekPl1c+N9knz1oPpKZZWnN3eLgOwZq7+mUGQTkYrONQIG4uW3lJehsGUWV?=
 =?us-ascii?Q?EkAGVbl37d3JfKBqgzsyp//icO+NxH4Pw/16Qe9Eof4WxBxFRT3+IQgNmpvA?=
 =?us-ascii?Q?aHm7me4Oq7y+bsULlZ/E3af4KrYkm23TnCug88rEOlpYNjXrfB5d4Suh7qUC?=
 =?us-ascii?Q?FyR1rX+TL7mfslQxKxoVAmokfjlW/5mLpH55EHzt/RnteYXaex1VB3y3/Cux?=
 =?us-ascii?Q?+TZrBX4xUy2tmrYKxRgSNs3QIHw2mU4144NM7bUzQGX5J66izyNcm2OMYsKy?=
 =?us-ascii?Q?wMkZruc88kIO1fPbYAuHz4DL4yjZ6l8zF7BSNy2gTikKhQhHhzf8LQQ/rz3W?=
 =?us-ascii?Q?ku/ziyAtnyBOP+ySNWYI6Xawq7Ic90Cc/5HLvsrYTZxAc39DZE0kG0i6ekbE?=
 =?us-ascii?Q?LT0Xa3zAYorQrRvRF99Ra7G2r+4Q88J1TCjN4U3vrdUCFYAd3eFvoPJAwcGH?=
 =?us-ascii?Q?ZjjZ2LJ69ZLyTqQIX7mk7doIvXtjJ3EZA+5LKMP5WCmzf9PVD83EBOPK56sn?=
 =?us-ascii?Q?EFPvtiTCps1xvyQOGMMwLG/IMLhWcEYJDnFe5IwPuv8P3p04/P7Wp0fBHQni?=
 =?us-ascii?Q?jItI3/7+lIgHCjGhxUGEFKIv4KUMUIPuA0ggnipolfDFue9j2qhf/UIqtNaq?=
 =?us-ascii?Q?yj3YFXJOTfSSjR59EWoNIxSl3R9ftjwdIpdj/k/M6ZND4LXKhrxkk3PCTnb+?=
 =?us-ascii?Q?hzF1jQSFOwTk5i/zOzHKmXfJuk89pPKyxSFuDr5mcBvoNSjn+ydQ9duDwVsZ?=
 =?us-ascii?Q?qAIkZ7D26trKD/Wih0Iln2D16odqJHxYYoFd74bZOmCC8XZwiXLuVuX4I0sO?=
 =?us-ascii?Q?yujaJ8nvLeMgtPEkV9T33mimfQQQqvoKv83DH1a4FqL9JY/N7VIbfO6Nnmvr?=
 =?us-ascii?Q?6WGBttFa95F5HsquI60ufPfUNb1sgCgGHb1tqgY1J82HzhzFVEW46hGIJW+2?=
 =?us-ascii?Q?cgwKqG/QvQW8hOgmTs4DeiEKM8ZPwRl4r0OY/j+kjDs6+XYxR7n3D8vWgpZz?=
 =?us-ascii?Q?TR5Pceu5TR69cF06b6kWBVFLTGVwYCaIzDKsonpQdGoqKB/9mjUcafuY90rV?=
 =?us-ascii?Q?gfYGJI3bHz+BeTU2E9DfUkB4cr/cvuXimuqDglV+aGHko5esSLzxqD4s1y4q?=
 =?us-ascii?Q?DzjfY5z73Yz0XEEyufhmLlOtySaLgGwe6a3gre7BLh0CqsdTmp42quC8S1D4?=
 =?us-ascii?Q?+2sojklmJHlcx6A09OBuUKiwXkcUlws=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6e7d02c-5907-4274-9812-08df5f77ee18
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:41.2927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uwMLaVVR5wT1lOTHbjP/WI23H9nQ+umvPsg6Y68rNdjhMW1ZSAgh1CiceCz6uEVs6aNtUA2gQQQ8Mj4dFBF04/YByu+BFJh8z2a3mmlSAG0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6316
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25457
Content-Type: text/plain; charset="utf-8"

submit_lava.sh builds the LAVA jobs by copying YAML templates and
rewriting them with sed, grep -A <n> and envsubst. A change to a
template can silently break the line-count based slicing, and the
result is only checked by the LAVA server.

Add scripts/lava_jobs.py. It renders one Jinja2 template per kind of
job (tests/templates/jobs), which includes the blocks of the LAVA
actions (tests/templates/blocks) and the shell commands of the negative
tests (tests/templates/steps). tests/templates/jobs.yml lists the
tests, the QEMU targets and the flash devices, and the values that
differ per test and per target. The generator rejects unsafe command
line arguments and values that would change the meaning of the YAML,
and parses the result before it writes it. For a test that does not
run on the target, it writes nothing and exits with code 3.

The mismatch keys test boots with the OVMF keys of trixie, or of
bookworm on trixie, as the old script did, so it works for every
release that CIP Core supports. initramfs-crash only runs on
qemu-amd64, as in CI, because the partition it corrupts is only known
there. The file name of the kernel-panic job now contains the target.

The new CI job lava-job-generator-tests runs flake8 and the unit tests
in tests/lava_generator. It runs in the build stage of a branch
pipeline only if scripts/lava_jobs.py, tests/lava_generator or
tests/templates change, so that a broken template is found before a
job is sent to LAVA.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 .gitlab-ci.yml                                |  19 +
 scripts/lava_jobs.py                          | 395 ++++++++++++++++++
 tests/lava_generator/lava_test_helpers.py     |  37 ++
 .../lava_generator/test_lava_branch_names.py  |  64 +++
 tests/lava_generator/test_lava_cli.py         | 210 ++++++++++
 tests/lava_generator/test_lava_core.py        | 284 +++++++++++++
 tests/lava_generator/test_lava_fragments.py   | 126 ++++++
 tests/lava_generator/test_lava_mcom_jobs.py   | 123 ++++++
 tests/lava_generator/test_lava_qemu_jobs.py   | 240 +++++++++++
 tests/lava_generator/test_lava_quoting.py     | 103 +++++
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
 .../blocks/test/swupdate_mcom.yml.j2          |  27 ++
 tests/templates/jobs.yml                      | 202 +++++++++
 tests/templates/jobs/iec.yml.j2               |  22 +
 tests/templates/jobs/secure_boot.yml.j2       |  25 ++
 .../jobs/secure_boot_negative.yml.j2          |  22 +
 tests/templates/jobs/swupdate.yml.j2          |  50 +++
 tests/templates/jobs/swupdate_negative.yml.j2 |  19 +
 .../templates/steps/corrupt_partition.yml.j2  |  11 +
 tests/templates/steps/corrupt_rootfs.yml.j2   |  16 +
 tests/templates/steps/corrupt_swu.yml.j2      |  15 +
 .../steps/corrupt_swu_artifact.yml.j2         |  18 +
 tests/templates/steps/no_postprocess.yml.j2   |  10 +
 tests/templates/steps/same_uuid.yml.j2        |  18 +
 .../steps/unsigned_bootloader.yml.j2          |  16 +
 tests/templates/steps/unsigned_kernel.yml.j2  |  16 +
 44 files changed, 2512 insertions(+)
 create mode 100755 scripts/lava_jobs.py
 create mode 100644 tests/lava_generator/lava_test_helpers.py
 create mode 100644 tests/lava_generator/test_lava_branch_names.py
 create mode 100644 tests/lava_generator/test_lava_cli.py
 create mode 100644 tests/lava_generator/test_lava_core.py
 create mode 100644 tests/lava_generator/test_lava_fragments.py
 create mode 100644 tests/lava_generator/test_lava_mcom_jobs.py
 create mode 100644 tests/lava_generator/test_lava_qemu_jobs.py
 create mode 100644 tests/lava_generator/test_lava_quoting.py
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
 create mode 100644 tests/templates/blocks/test/swupdate_mcom.yml.j2
 create mode 100644 tests/templates/jobs.yml
 create mode 100644 tests/templates/jobs/iec.yml.j2
 create mode 100644 tests/templates/jobs/secure_boot.yml.j2
 create mode 100644 tests/templates/jobs/secure_boot_negative.yml.j2
 create mode 100644 tests/templates/jobs/swupdate.yml.j2
 create mode 100644 tests/templates/jobs/swupdate_negative.yml.j2
 create mode 100644 tests/templates/steps/corrupt_partition.yml.j2
 create mode 100644 tests/templates/steps/corrupt_rootfs.yml.j2
 create mode 100644 tests/templates/steps/corrupt_swu.yml.j2
 create mode 100644 tests/templates/steps/corrupt_swu_artifact.yml.j2
 create mode 100644 tests/templates/steps/no_postprocess.yml.j2
 create mode 100644 tests/templates/steps/same_uuid.yml.j2
 create mode 100644 tests/templates/steps/unsigned_bootloader.yml.j2
 create mode 100644 tests/templates/steps/unsigned_kernel.yml.j2

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 85feecdb..e0a46dd8 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -952,6 +952,25 @@ cve-checks:
     paths:
       - cve-reports
=20
+lava-job-generator-tests:
+  stage: build
+  needs: []
+  image: debian:trixie
+  tags:
+    - small
+  script:
+    - apt-get update && DEBIAN_FRONTEND=3Dnoninteractive apt-get install -=
y --no-install-recommends python3 python3-yaml python3-jinja2 python3-flake=
8
+    - python3 -m flake8 --max-line-length 100 scripts/lava_jobs.py tests/l=
ava_generator
+    - python3 -m unittest discover -s tests/lava_generator
+  rules:
+    - !reference [.skip_rules, rules]
+    - changes:
+        - scripts/lava_jobs.py
+        - tests/lava_generator/**/*
+        - tests/templates/**/*
+      when: on_success
+    - when: never
+
 include: '.reproducible-check-ci.yml'
=20
 lavacli-container:
diff --git a/scripts/lava_jobs.py b/scripts/lava_jobs.py
new file mode 100755
index 00000000..e4751a3f
--- /dev/null
+++ b/scripts/lava_jobs.py
@@ -0,0 +1,395 @@
+#!/usr/bin/env python3
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Generate LAVA job definitions from YAML fragments."""
+
+import argparse
+import json
+import os
+import re
+import sys
+from pathlib import Path
+from typing import Any, Mapping
+
+import jinja2
+import yaml
+
+TEMPLATES_DIR =3D Path(__file__).resolve().parent.parent / "tests" / "temp=
lates"
+JOBS_FILE =3D TEMPLATES_DIR / "jobs.yml"
+ENV =3D jinja2.Environment(
+    loader=3Djinja2.FileSystemLoader(TEMPLATES_DIR),
+    undefined=3Djinja2.StrictUndefined,
+    keep_trailing_newline=3DTrue,
+    trim_blocks=3DTrue,
+    lstrip_blocks=3DTrue,
+    # Not {# #}: that would start a comment in shell code like ${#array}.
+    comment_start_string=3D"<#",
+    comment_end_string=3D"#>",
+    autoescape=3DFalse,
+)
+# A JSON string is a valid YAML scalar: use for a variable that is a whole=
 value.
+ENV.filters["q"] =3D lambda value: json.dumps(value, ensure_ascii=3DFalse)
+
+
+def load_yaml(path: Path) -> Any:
+    """Parse a YAML file."""
+    return yaml.safe_load(Path(path).read_text())
+
+
+DEFAULT_PROJECT_URL =3D "https://s3.eu-central-1.amazonaws.com/download2.c=
ip-project.org/cip-core"
+
+# QEMU options per target, one option with its value per entry. The OVMF
+# firmware of qemu-amd64 depends on the release, see ovmf_args().
+IMAGE_ARGS =3D {
+    "qemu-amd64": (
+        "-cpu Haswell,-pcid,-x2apic,-tsc-deadline,-hle,-invpcid,-rtm",
+        "-machine q35,accel=3Dtcg",
+        "-smp 4",
+        "-global ICH9-LPC.noreboot=3Doff",
+        "-device ide-hd,drive=3Ddisk",
+        "-device virtio-net-pci,netdev=3Dnet",
+        "-global ICH9-LPC.disable_s3=3D1",
+        "-global isa-fdc.driveA=3D",
+        "-device tpm-tis,tpmdev=3Dtpm0",
+    ),
+    "qemu-arm64": (
+        "-cpu cortex-a57",
+        "-machine virt",
+        "-smp 4",
+        "-device virtio-serial-device",
+        "-device virtconsole,chardev=3Dcon",
+        "-chardev vc,id=3Dcon",
+        "-device virtio-blk-device,drive=3Ddisk",
+        "-device virtio-net-device,netdev=3Dnet",
+        "-device tpm-tis-device,tpmdev=3Dtpm0",
+    ),
+    "qemu-arm": (
+        "-cpu cortex-a15",
+        "-machine virt",
+        "-smp 2",
+        "-device virtio-serial-device",
+        "-device virtconsole,chardev=3Dcon",
+        "-chardev vc,id=3Dcon",
+        "-device virtio-blk-device,drive=3Ddisk",
+        "-device virtio-net-device,netdev=3Dnet",
+        "-device tpm-tis-device,tpmdev=3Dtpm0",
+    ),
+}
+OVMF_TARGETS =3D ("qemu-amd64",)
+
+QEMU_TARGETS =3D tuple(IMAGE_ARGS)
+FIRMWARE_TARGETS =3D ("qemu-arm64", "qemu-arm")
+
+
+def load_config() -> dict:
+    """Read jobs.yml once and check the keys the generator needs.
+
+    Exits with a message instead of a traceback if the file is broken.
+    """
+    try:
+        config =3D load_yaml(JOBS_FILE)
+        defaults =3D config["defaults"]
+        config =3D {
+            # Real devices on which the whole disk is flashed (swupdate, s=
ecure
+            # boot and other tests that need a full disk), target -> devic=
e.
+            # The device names the blocks in tests/templates/blocks:
+            # header/<device>.yml.j2, deploy/<device>.yml.j2, ...
+            "flash_devices": dict(config.get("flash_devices") or {}),
+            # The targets a test runs on if it has no `targets` key.
+            # `also_on_flash` adds the flash devices.
+            "targets": tuple(defaults["targets"] or ()),
+            # Values a test may override in jobs.yml (values,
+            # per_arch.<target>.values), and the parameters of the blocks.
+            "values": dict(defaults.get("values") or {}),
+            "tests": dict(config["tests"] or {}),
+        }
+    except (KeyError, TypeError, ValueError, AttributeError, yaml.YAMLErro=
r, OSError) as error:
+        raise SystemExit(f"error: cannot read {JOBS_FILE}: {error!r}") fro=
m None
+    unknown =3D set(config["targets"]) - set(QEMU_TARGETS)
+    if unknown:
+        raise SystemExit(
+            f"error: defaults.targets of {JOBS_FILE} has unknown QEMU targ=
ets: {sorted(unknown)}")
+    return config
+
+
+CONFIG =3D load_config()
+FLASH_DEVICES: dict[str, str] =3D CONFIG["flash_devices"]
+DEFAULT_TARGETS: tuple[str, ...] =3D CONFIG["targets"]
+DEFAULT_VALUES: dict[str, Any] =3D CONFIG["values"]
+
+
+def all_targets() -> tuple[str, ...]:
+    """Return the QEMU targets and the flash devices."""
+    return QEMU_TARGETS + tuple(FLASH_DEVICES)
+
+
+TARGETS =3D all_targets()
+
+# Variables the templates write with the q filter: any text is allowed. Al=
l
+# other values are put into plain YAML text and checked by check_values().
+# A new variable that can hold free text goes here and is written as
+# {{ name | q }} in the templates.
+QUOTED_VALUES =3D frozenset({
+    "job_title", "start_monitor", "end_monitor", "start_message", "test_fu=
nction",
+    "boot_message",
+})
+
+
+def render_template(name: str, variables: Mapping[str, Any]) -> str:
+    """Render a template of the templates directory, e.g. "blocks/boot/qem=
u.yml.j2"."""
+    return ENV.get_template(name).render(variables)
+
+
+def fragment_template(name: str) -> str:
+    """Return the template name of a fragment of blocks/ or steps/."""
+    found =3D [f"{d}/{name}.yml.j2" for d in ("blocks", "steps")
+             if (TEMPLATES_DIR / d / f"{name}.yml.j2").exists()]
+    if not found:
+        raise FileNotFoundError(name)
+    if len(found) > 1:
+        raise ValueError(f"fragment {name} exists in blocks/ and steps/")
+    return found[0]
+
+
+def render_fragment(name: str, variables: Mapping[str, Any]) -> str:
+    """Render a fragment of blocks/ or steps/ with Jinja2."""
+    return render_template(fragment_template(name), variables)
+
+
+def load_fragment(name: str, variables: Mapping[str, Any]) -> Any:
+    """Render a fragment and parse the result as YAML."""
+    return yaml.safe_load(render_fragment(name, variables))
+
+
+def ovmf_args(release: str) -> tuple[str, ...]:
+    """Return the QEMU options for the OVMF firmware with the keys of rele=
ase."""
+    keys =3D f"/root/keys/{release}-ovmf"
+    return (
+        f"-drive if=3Dpflash,format=3Draw,unit=3D0,readonly=3Don,file=3D{k=
eys}/OVMF_CODE_4M.secboot.fd",
+        f"-drive if=3Dpflash,format=3Draw,file=3D{keys}/OVMF_VARS_4M.snake=
oil.fd",
+    )
+
+
+def image_args(target: str, release: str) -> str:
+    """Return the QEMU arguments of a target, using OVMF keys of release."=
""
+    args =3D IMAGE_ARGS.get(target, ())
+    if target in OVMF_TARGETS:
+        args +=3D ovmf_args(release)
+    return " ".join(args)
+
+
+def context_architecture(target: str) -> str:
+    """Return the architecture of the LAVA context of a target.
+
+    Only the QEMU jobs use a context; flash devices have none, so they
+    get an empty string. ValueError if the target is in neither table.
+    """
+    if target in QEMU_TARGETS:
+        return target.split("-", 1)[1]
+    if target in FLASH_DEVICES:
+        return ""
+    raise ValueError(f"no context architecture for target: {target}")
+
+
+def build_variables(
+    target: str,
+    release: str,
+    branch: str,
+    iec_timeout: str,
+    project_url: str =3D DEFAULT_PROJECT_URL,
+) -> dict[str, Any]:
+    """Return the globally known substitution values."""
+    imageargs =3D image_args(target, release)
+    return {
+        "branch": branch,
+        "distribution": release,
+        "project_url": project_url,
+        "image_url": (f"{project_url}/{branch}/{target}/"
+                      f"cip-core-image-security-cip-core-{release}-{target=
}"),
+        "architecture": target,
+        "context_architecture": context_architecture(target),
+        "imageargs": imageargs,
+        "firmware": target in FIRMWARE_TARGETS,
+        "platform": "flash" if target in FLASH_DEVICES else "qemu",
+        "device": FLASH_DEVICES.get(target, "qemu"),
+        # Left out if empty: a template that uses it then fails as undefin=
ed.
+        **({"IEC_TEST_TIMEOUT_MINUTES": iec_timeout} if iec_timeout else {=
}),
+    }
+
+
+def write_job(job: dict, path: Path) -> None:
+    """Write a job definition as YAML."""
+    text =3D yaml.safe_dump(job, sort_keys=3DFalse, default_flow_style=3DF=
alse)
+    Path(path).write_text(text)
+
+
+def load_jobs() -> dict:
+    """Return the per-test job descriptions from jobs.yml (do not mutate).=
"""
+    return CONFIG["tests"]
+
+
+def job_spec(test: str) -> dict:
+    """Return the description of one test; ValueError if unknown."""
+    jobs =3D load_jobs()
+    if test not in jobs:
+        raise ValueError(f"unknown test: {test}")
+    return jobs[test]
+
+
+def is_supported(test: str, target: str) -> bool:
+    """Tell whether a job exists for this test and target."""
+    spec =3D job_spec(test)
+    default =3D DEFAULT_TARGETS + (tuple(FLASH_DEVICES) if spec.get("also_=
on_flash") else ())
+    return target in spec.get("targets", default)
+
+
+def output_filename(test: str, target: str) -> str:
+    """Return the job file name for a test and target."""
+    try:
+        return job_spec(test)["output_name"].format(test=3Dtest, target=3D=
target)
+    except (KeyError, IndexError) as error:
+        raise ValueError(f"bad output_name of {test}: unknown placeholder =
{error}") from None
+
+
+# The mismatch keys test boots with the OVMF keys of another release from
+# /root/keys/<release>-ovmf. Every release uses the trixie keys, trixie
+# itself uses the bookworm keys.
+MISMATCH_KEYS =3D "trixie"
+MISMATCH_KEYS_TRIXIE =3D "bookworm"
+
+
+def other_release(release: str) -> str:
+    """Return the release whose OVMF keys do not match."""
+    return MISMATCH_KEYS_TRIXIE if release =3D=3D MISMATCH_KEYS else MISMA=
TCH_KEYS
+
+
+def arch_spec(spec: dict, target: str) -> dict:
+    """Return the per-target part of a test description."""
+    return spec.get("per_arch", {}).get(target, {})
+
+
+def check_values(values: Mapping[str, Any]) -> None:
+    """Reject text that would change the meaning of a plain YAML scalar.""=
"
+    for name, value in values.items():
+        if value is None or isinstance(value, (bool, int, float)):
+            continue
+        if not isinstance(value, str):
+            raise ValueError(f"value of {name} must be text, a number or a=
 boolean: {value!r}")
+        if name in QUOTED_VALUES:
+            continue
+        if (": " in value or re.search(r"\s#", value) or '"' in value or "=
\\" in value
+                or "\n" in value or value.endswith(":") or value.startswit=
h("#")
+                or (value and value[0] in "*&![]{}|>@%'`")
+                or value =3D=3D "-" or value.startswith("- ") or value !=
=3D value.strip()):
+            raise ValueError(f"value of {name} is not usable in plain YAML=
: {value!r}")
+        if value and (yaml.safe_load(value) is None or isinstance(yaml.saf=
e_load(value), bool)):
+            raise ValueError(f"value of {name} is read as null or boolean =
in plain YAML: "
+                             f"{value!r}")
+
+
+def job_variables(spec: dict, target: str, variables: Mapping[str, Any]) -=
> dict:
+    """Combine global variables with per-test and per-target values."""
+    arch =3D arch_spec(spec, target)
+    own =3D {**DEFAULT_VALUES, **spec.get("values", {}), **arch.get("value=
s", {})}
+    clash =3D set(own) & set(variables)
+    if clash:
+        raise ValueError(f"values must not set {sorted(clash)}")
+    check_values(own)
+    merged =3D dict(variables)
+    merged.update(own)
+    if spec.get("swap_ovmf"):
+        # Mismatch keys test: boot with OVMF keys of the other release.
+        release =3D other_release(variables["distribution"])
+        merged["imageargs"] =3D image_args(target, release)
+    return merged
+
+
+def render_job(spec: dict, values: Mapping[str, Any]) -> dict:
+    """Render the job template of a test (tests/templates/jobs) and parse =
it."""
+    return yaml.safe_load(render_template(f"jobs/{spec['template']}.yml.j2=
", values))
+
+
+def build_job(test: str, target: str, variables: Mapping[str, Any]) -> dic=
t:
+    """Build the LAVA job definition for a test and target."""
+    spec =3D job_spec(test)
+    if not is_supported(test, target):
+        raise ValueError(f"unsupported combination: {test} on {target}")
+    values =3D job_variables(spec, target, {**variables, "test_function": =
test})
+    return render_job(spec, values)
+
+
+def safe_name(value: str) -> str:
+    """Argparse type: a name that can be put into YAML text without quotin=
g."""
+    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._/+-]*", value):
+        raise argparse.ArgumentTypeError(f"invalid name: {value!r}")
+    return value
+
+
+def minutes(value: str) -> str:
+    """Argparse type: a number of minutes, or empty for the tests that nee=
d none."""
+    if not re.fullmatch(r"([1-9]\d*)?", value):
+        raise argparse.ArgumentTypeError(f"invalid number of minutes: {val=
ue!r}")
+    return value
+
+
+def safe_url(value: str) -> str:
+    """Argparse type: an http(s) URL without characters special to YAML.""=
"
+    if not re.fullmatch(r"https?://[A-Za-z0-9][A-Za-z0-9._/+:-]*", value):
+        raise argparse.ArgumentTypeError(f"invalid URL: {value!r}")
+    return value.rstrip("/")
+
+
+def parse_args(argv: list[str] | None) -> argparse.Namespace:
+    parser =3D argparse.ArgumentParser(description=3D__doc__)
+    parser.add_argument("--test", required=3DTrue, choices=3Dlist(load_job=
s()))
+    parser.add_argument("--target", required=3DTrue, choices=3Dall_targets=
())
+    parser.add_argument("--release", required=3DTrue, type=3Dsafe_name)
+    parser.add_argument("--branch", required=3DTrue, type=3Dsafe_name)
+    parser.add_argument("--iec-timeout", required=3DTrue, type=3Dminutes)
+    parser.add_argument("--out", required=3DTrue, type=3DPath)
+    parser.add_argument(
+        "--project-url",
+        type=3Dsafe_url,
+        default=3Dos.environ.get("CIP_LAVA_PROJECT_URL") or DEFAULT_PROJEC=
T_URL,
+        help=3D"base URL of the deployed artifacts "
+             "(default: $CIP_LAVA_PROJECT_URL or %(default)s)",
+    )
+    return parser.parse_args(argv)
+
+
+# Exit code for a test that does not run on the target.
+EXIT_UNSUPPORTED =3D 3
+
+
+def main(argv: list[str] | None =3D None) -> int:
+    """Write the job definition for --test/--target into --out."""
+    args =3D parse_args(argv)
+    try:
+        variables =3D build_variables(
+            args.target, args.release, args.branch, args.iec_timeout, args=
.project_url
+        )
+        if not is_supported(args.test, args.target):
+            print(f"error: {args.test} does not run on {args.target}, noth=
ing written",
+                  file=3Dsys.stderr)
+            return EXIT_UNSUPPORTED
+        job =3D build_job(args.test, args.target, variables)
+        name =3D output_filename(args.test, args.target)
+    except (jinja2.exceptions.TemplateError, yaml.YAMLError, ValueError) a=
s error:
+        print(f"error: {error}", file=3Dsys.stderr)
+        return 1
+    args.out.mkdir(parents=3DTrue, exist_ok=3DTrue)
+    path =3D args.out / name
+    write_job(job, path)
+    print(path)
+    return 0
+
+
+if __name__ =3D=3D "__main__":
+    sys.exit(main())
diff --git a/tests/lava_generator/lava_test_helpers.py b/tests/lava_generat=
or/lava_test_helpers.py
new file mode 100644
index 00000000..d59ea4ef
--- /dev/null
+++ b/tests/lava_generator/lava_test_helpers.py
@@ -0,0 +1,37 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Shared setup and helpers for the LAVA job generator tests."""
+
+import pathlib
+import sys
+
+TEMPLATES =3D pathlib.Path(__file__).resolve().parent.parent / "templates"
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "scri=
pts"))
+
+import lava_jobs  # noqa: E402
+
+
+def variables(target, release=3D"trixie"):
+    return lava_jobs.build_variables(target, release, "br", "30")
+
+
+def build(test, target, release=3D"trixie"):
+    return lava_jobs.build_job(test, target, variables(target, release))
+
+
+def all_strings(node):
+    if isinstance(node, dict):
+        for value in node.values():
+            yield from all_strings(value)
+    elif isinstance(node, list):
+        for value in node:
+            yield from all_strings(value)
+    elif isinstance(node, str):
+        yield node
diff --git a/tests/lava_generator/test_lava_branch_names.py b/tests/lava_ge=
nerator/test_lava_branch_names.py
new file mode 100644
index 00000000..b0c14758
--- /dev/null
+++ b/tests/lava_generator/test_lava_branch_names.py
@@ -0,0 +1,64 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests that branch and distribution names are kept verbatim."""
+
+import pathlib
+import sys
+import unittest
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import all_strings, lava_jobs  # noqa: E402
+
+
+BRANCHES =3D ("fix-sda-x", "a.swu-b", "x-bootx64.efi-y", "trixie-ovmf",
+            "x-overlay-1.1.1.4")
+# (test, target) pairs that run the sda, .swu, bootx64.efi and OVMF rewrit=
es.
+REWRITING_JOBS =3D (
+    ("kernel-panic", "qemu-amd64"),
+    ("secure-boot-unsigned-bootloader", "qemu-arm64"),
+    ("secure-boot-unsigned-kernel", "qemu-arm"),
+    ("secure-boot-mismatch-keys", "qemu-amd64"),
+    ("swupdate", "x86-uefi"),
+)
+
+
+class BranchVerbatimTests(unittest.TestCase):
+    def test_urls_keep_branch_verbatim(self):
+        for branch in BRANCHES:
+            for test, target in REWRITING_JOBS:
+                with self.subTest(branch=3Dbranch, test=3Dtest, target=3Dt=
arget):
+                    v =3D lava_jobs.build_variables(target, "trixie", bran=
ch, "30")
+                    job =3D lava_jobs.build_job(test, target, v)
+                    urls =3D [s for s in all_strings(job)
+                            if s.startswith(lava_jobs.DEFAULT_PROJECT_URL)=
]
+                    self.assertTrue(urls)
+                    for url in urls:
+                        self.assertIn(f"/{branch}/", url)
+
+    def test_mcom_overlay_only_renamed_in_overlay_name(self):
+        v =3D lava_jobs.build_variables("x86-uefi", "overlay-1.1.1.4", "x-=
overlay-1.1.1.4", "30")
+        job =3D lava_jobs.build_job("swupdate", "x86-uefi", v)
+        text =3D "\n".join(all_strings(job))
+        self.assertIn("/x-overlay-1.1.1.4/", text)
+        self.assertIn("cip-core-overlay-1.1.1.4-x86-uefi", text)
+        self.assertNotIn("x-overlay-2.1.1.4", text)
+        self.assertIn("--output overlay-2.1.1.4.tar.gz", text)
+
+    def test_distribution_kept_verbatim(self):
+        v =3D lava_jobs.build_variables("qemu-arm64", "sda.swu", "br", "30=
")
+        job =3D lava_jobs.build_job("secure-boot-unsigned-kernel", "qemu-a=
rm64", v)
+        text =3D "\n".join(all_strings(job))
+        self.assertIn("cip-core-sda.swu-qemu-arm64.wic", text)
+        self.assertIn("/dev/vda2", text)
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_cli.py b/tests/lava_generator/t=
est_lava_cli.py
new file mode 100644
index 00000000..09fed8c1
--- /dev/null
+++ b/tests/lava_generator/test_lava_cli.py
@@ -0,0 +1,210 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests for the lava_jobs command line and its error handling."""
+
+import pathlib
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+import jinja2
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import all_strings, build, lava_jobs  # noqa: E402
+
+
+class CommandLineTests(unittest.TestCase):
+    def test_mismatch_keys_arm64_writes_nothing(self):
+        with tempfile.TemporaryDirectory() as d, mock.patch("sys.stderr"):
+            rc =3D lava_jobs.main(["--test", "secure-boot-mismatch-keys",
+                                 "--target", "qemu-arm64", "--release", "t=
rixie",
+                                 "--branch", "br", "--iec-timeout", "30", =
"--out", d])
+            self.assertEqual(rc, lava_jobs.EXIT_UNSUPPORTED)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_unknown_test_exits_nonzero(self):
+        with self.assertRaises(ValueError):
+            build("no-such-test", "qemu-amd64")
+        with tempfile.TemporaryDirectory() as d, \
+                mock.patch("sys.stderr"), self.assertRaises(SystemExit) as=
 cm:
+            lava_jobs.main(["--test", "no-such-test", "--target", "qemu-am=
d64",
+                            "--release", "trixie", "--branch", "br",
+                            "--iec-timeout", "30", "--out", d])
+        self.assertEqual(cm.exception.code, 2)
+
+    def test_malformed_target_exits_nonzero(self):
+        for target in ("qemu", "foo"):
+            with self.subTest(target=3Dtarget), tempfile.TemporaryDirector=
y() as d:
+                with mock.patch("sys.stderr"), self.assertRaises(SystemExi=
t) as cm:
+                    lava_jobs.main(["--test", "swupdate", "--target", targ=
et,
+                                    "--release", "trixie", "--branch", "br=
",
+                                    "--iec-timeout", "30", "--out", d])
+                self.assertEqual(cm.exception.code, 2)
+                self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_main_writes_output_filename(self):
+        with tempfile.TemporaryDirectory() as d:
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, 0)
+            out =3D pathlib.Path(d) / "swupdate_qemu-arm.yml"
+            self.assertEqual(lava_jobs.load_yaml(out)["device_type"], "qem=
u")
+
+    def test_main_creates_missing_out_dir(self):
+        with tempfile.TemporaryDirectory() as d:
+            out =3D pathlib.Path(d) / "a" / "b"
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", str(out)]=
)
+            self.assertEqual(rc, 0)
+            self.assertTrue((out / "swupdate_qemu-arm.yml").exists())
+
+    def test_main_reports_missing_variable(self):
+        with tempfile.TemporaryDirectory() as d, \
+                mock.patch.object(lava_jobs, "build_job",
+                                  side_effect=3Djinja2.exceptions.Undefine=
dError("'x' is undefined")):
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, 1)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_output_name_bad_placeholder_exits_1(self):
+        spec =3D dict(lava_jobs.job_spec("swupdate"), output_name=3D"{nope=
}.yml")
+        with tempfile.TemporaryDirectory() as d, mock.patch("sys.stderr") =
as err, \
+                mock.patch.object(lava_jobs, "job_spec", return_value=3Dsp=
ec):
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, 1)
+            self.assertTrue(err.write.call_args_list[0].args[0].startswith=
("error:"))
+
+    def _exit_code(self, *extra):
+        with tempfile.TemporaryDirectory() as d:
+            argv =3D ["--test", "swupdate", "--target", "qemu-arm", "--rel=
ease", "trixie",
+                    "--branch", "br", "--iec-timeout", "30", "--out", d]
+            for flag, value in zip(extra[::2], extra[1::2]):
+                argv[argv.index(flag) + 1] =3D value
+            with mock.patch("sys.stderr"), self.assertRaises(SystemExit) a=
s cm:
+                lava_jobs.main(argv)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+            return cm.exception.code
+
+    def test_unsafe_branch_and_release_exit_2(self):
+        for flag in ("--branch", "--release"):
+            for value in ("a b", 'a"b', "a'b", "{{x}}", "-x", "", "a:b", "=
a\nb"):
+                with self.subTest(flag=3Dflag, value=3Dvalue):
+                    self.assertEqual(self._exit_code(flag, value), 2)
+
+    def test_safe_branch_names_accepted(self):
+        for value in ("fix-sda-x", "a.swu-b", "feature/x_y+z", "3090330197=
"):
+            with self.subTest(value=3Dvalue), tempfile.TemporaryDirectory(=
) as d:
+                rc =3D lava_jobs.main(["--test", "swupdate", "--target", "=
qemu-arm",
+                                     "--release", "trixie", "--branch", va=
lue,
+                                     "--iec-timeout", "30", "--out", d])
+                self.assertEqual(rc, 0)
+
+    def test_unsafe_project_url_exits_2(self):
+        for value in ("http://x y", "ftp://x", "https://x/a#b", "x", ""):
+            with self.subTest(value=3Dvalue):
+                self.assertEqual(self._exit_code_url(value), 2)
+
+    def _exit_code_url(self, value):
+        with tempfile.TemporaryDirectory() as d, mock.patch("sys.stderr"),=
 \
+                self.assertRaises(SystemExit) as cm:
+            lava_jobs.main(["--test", "swupdate", "--target", "qemu-arm", =
"--release", "trixie",
+                            "--branch", "br", "--iec-timeout", "30", "--ou=
t", d,
+                            "--project-url", value])
+        return cm.exception.code
+
+    def test_project_url_trailing_slash_stripped(self):
+        urls =3D self._job_urls(["--project-url", "https://example.org/x/"=
], {})
+        self.assertTrue(urls)
+        for url in urls:
+            self.assertTrue(url.startswith("https://example.org/x/br/"), u=
rl)
+
+    def test_non_numeric_iec_timeout_exits_2(self):
+        for value in ("x", "1 2", "30\n", "-1", "1.5", "010", "0"):
+            with self.subTest(value=3Dvalue):
+                self.assertEqual(self._exit_code("--iec-timeout", value), =
2)
+
+    def test_unknown_steps_value_exits_1(self):
+        with tempfile.TemporaryDirectory() as d, \
+                mock.patch.dict(lava_jobs.job_spec("swupdate-corrupt-swu")=
["values"],
+                                {"steps": "no_such_steps"}):
+            rc =3D lava_jobs.main(["--test", "swupdate-corrupt-swu", "--ta=
rget", "qemu-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, 1)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_iec_with_empty_timeout_fails_early(self):
+        with tempfile.TemporaryDirectory() as d:
+            rc =3D lava_jobs.main(["--test", "IEC", "--target", "qemu-arm"=
,
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "", "--out", d])
+            self.assertEqual(rc, 1)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_iec_timeout_empty_is_fine_for_other_tests(self):
+        with tempfile.TemporaryDirectory() as d:
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "", "--out", d])
+            self.assertEqual(rc, 0)
+
+    def test_mismatch_keys_every_release(self):
+        for release, keys in (("buster", "trixie"), ("bullseye", "trixie")=
,
+                              ("bookworm", "trixie"), ("trixie", "bookworm=
"),
+                              ("forky", "trixie"), ("sid", "trixie")):
+            with self.subTest(release=3Drelease), tempfile.TemporaryDirect=
ory() as d:
+                rc =3D lava_jobs.main(["--test", "secure-boot-mismatch-key=
s",
+                                     "--target", "qemu-amd64", "--release"=
, release,
+                                     "--branch", "br", "--iec-timeout", ""=
, "--out", d])
+                self.assertEqual(rc, 0)
+                job =3D (pathlib.Path(d) /
+                       "secure-boot-mismatch-keys_mismatch_keys_qemu-amd64=
.yml").read_text()
+                self.assertIn(f"/root/keys/{keys}-ovmf/", job)
+                self.assertNotIn(f"/root/keys/{release}-ovmf/", job)
+
+    def _job_urls(self, argv, env):
+        with tempfile.TemporaryDirectory() as d, mock.patch.dict("os.envir=
on", env, clear=3DFalse):
+            rc =3D lava_jobs.main(["--test", "swupdate", "--target", "qemu=
-arm",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d] + argv=
)
+            self.assertEqual(rc, 0)
+            job =3D lava_jobs.load_yaml(pathlib.Path(d) / "swupdate_qemu-a=
rm.yml")
+        return [s for s in all_strings(job) if s.startswith("http")]
+
+    def test_project_url_option(self):
+        urls =3D self._job_urls(["--project-url", "https://example.org/x"]=
,
+                              {"CIP_LAVA_PROJECT_URL": "https://env.exampl=
e.org"})
+        self.assertTrue(urls)
+        for url in urls:
+            self.assertTrue(url.startswith("https://example.org/x/br/"), u=
rl)
+
+    def test_project_url_env(self):
+        urls =3D self._job_urls([], {"CIP_LAVA_PROJECT_URL": "https://env.=
example.org"})
+        self.assertTrue(urls)
+        for url in urls:
+            self.assertTrue(url.startswith("https://env.example.org/br/"),=
 url)
+
+    def test_project_url_env_empty_uses_default(self):
+        urls =3D self._job_urls([], {"CIP_LAVA_PROJECT_URL": ""})
+        self.assertTrue(urls)
+        for url in urls:
+            self.assertTrue(url.startswith(lava_jobs.DEFAULT_PROJECT_URL +=
 "/br/"), url)
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_core.py b/tests/lava_generator/=
test_lava_core.py
new file mode 100644
index 00000000..23d0fdda
--- /dev/null
+++ b/tests/lava_generator/test_lava_core.py
@@ -0,0 +1,284 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests for variable building, firmware and job writing."""
+
+import argparse
+import pathlib
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+import jinja2
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import all_strings, build, lava_jobs  # noqa: E402
+
+
+class CoreTests(unittest.TestCase):
+    def test_build_variables_context_arch(self):
+        v =3D lava_jobs.build_variables("qemu-arm64", "trixie", "next", "3=
0")
+        self.assertEqual(v["context_architecture"], "arm64")
+
+    def test_build_variables_imageargs_amd64_uses_release(self):
+        v =3D lava_jobs.build_variables("qemu-amd64", "trixie", "next", "3=
0")
+        self.assertIn("trixie-ovmf", v["imageargs"])
+
+    def test_image_args_amd64_uses_release_ovmf(self):
+        args =3D lava_jobs.image_args("qemu-amd64", "bookworm")
+        self.assertIn("file=3D/root/keys/bookworm-ovmf/OVMF_CODE_4M.secboo=
t.fd", args)
+        self.assertIn("file=3D/root/keys/bookworm-ovmf/OVMF_VARS_4M.snakeo=
il.fd", args)
+
+    def test_image_args_constants_hold_no_placeholder(self):
+        for target, args in lava_jobs.IMAGE_ARGS.items():
+            with self.subTest(target=3Dtarget):
+                self.assertIsInstance(args, tuple)
+                for arg in args:
+                    self.assertNotIn("$", arg)
+                    self.assertNotIn("{", arg)
+
+    def test_image_args_one_option_per_entry(self):
+        for target, args in lava_jobs.IMAGE_ARGS.items():
+            with self.subTest(target=3Dtarget):
+                for arg in args:
+                    self.assertTrue(arg.startswith("-"), arg)
+                    self.assertEqual(len(arg.split()), 2, arg)
+
+    def test_image_args_arm_unchanged(self):
+        self.assertEqual(
+            lava_jobs.image_args("qemu-arm", "trixie"),
+            "-cpu cortex-a15 -machine virt -smp 2 -device virtio-serial-de=
vice "
+            "-device virtconsole,chardev=3Dcon -chardev vc,id=3Dcon "
+            "-device virtio-blk-device,drive=3Ddisk -device virtio-net-dev=
ice,netdev=3Dnet "
+            "-device tpm-tis-device,tpmdev=3Dtpm0")
+
+    def test_build_variables_imageargs_empty_for_unknown_target(self):
+        v =3D lava_jobs.build_variables("x86-uefi", "trixie", "next", "30"=
)
+        self.assertEqual(v["imageargs"], "")
+
+    def test_platform_variable(self):
+        for target, platform in (("qemu-amd64", "qemu"), ("qemu-arm", "qem=
u"),
+                                 ("x86-uefi", "flash")):
+            with self.subTest(target=3Dtarget):
+                v =3D lava_jobs.build_variables(target, "trixie", "next", =
"30")
+                self.assertEqual(v["platform"], platform)
+
+    def test_test_definition_names_are_unique(self):
+        # LAVA rejects a job whose test definitions share a name.
+        for test in lava_jobs.load_jobs():
+            for target in lava_jobs.all_targets():
+                if not lava_jobs.is_supported(test, target):
+                    continue
+                with self.subTest(test=3Dtest, target=3Dtarget):
+                    job =3D build(test, target)
+                    names =3D [d["name"] for a in job["actions"] if "test"=
 in a
+                             for d in a["test"].get("definitions", [])]
+                    self.assertEqual(len(names), len(set(names)), names)
+
+    def test_every_job_has_a_template_file(self):
+        for test, spec in lava_jobs.load_jobs().items():
+            with self.subTest(test=3Dtest):
+                self.assertIn("template", spec)
+                path =3D lava_jobs.TEMPLATES_DIR / "jobs" / f"{spec['templ=
ate']}.yml.j2"
+                self.assertTrue(path.exists(), path)
+
+    def test_every_job_template_is_used(self):
+        used =3D {spec["template"] for spec in lava_jobs.load_jobs().value=
s()}
+        jobs_dir =3D lava_jobs.TEMPLATES_DIR / "jobs"
+        files =3D {p.name.removesuffix(".yml.j2") for p in jobs_dir.glob("=
*.yml.j2")}
+        self.assertEqual(files, used)
+
+    def test_job_description_has_only_known_keys(self):
+        known =3D {"template", "output_name", "targets", "also_on_flash", =
"values", "per_arch",
+                 "swap_ovmf"}
+        for test, spec in lava_jobs.load_jobs().items():
+            with self.subTest(test=3Dtest):
+                self.assertEqual(set(spec) - known, set())
+                for arch in spec.get("per_arch", {}).values():
+                    self.assertEqual(set(arch) - {"values"}, set())
+
+    def test_flash_tests_set_the_flash_key(self):
+        self.assertEqual(
+            {t for t, s in lava_jobs.load_jobs().items() if s.get("also_on=
_flash")},
+            {"IEC", "secure-boot", "swupdate"})
+        for test, spec in lava_jobs.load_jobs().items():
+            with self.subTest(test=3Dtest):
+                self.assertFalse("also_on_flash" in spec and "targets" in =
spec)
+
+    def test_context_architecture_flash_device_is_empty(self):
+        v =3D lava_jobs.build_variables("x86-uefi", "trixie", "next", "30"=
)
+        self.assertEqual(v["context_architecture"], "")
+
+    def test_unknown_target_raises_valueerror(self):
+        for target in ("nodash", "foo-bar"):
+            with self.subTest(target=3Dtarget), self.assertRaises(ValueErr=
or):
+                lava_jobs.context_architecture(target)
+
+    def test_project_url_rejects_empty_host(self):
+        for url in ("https:///", "https://"):
+            with self.subTest(url=3Durl), self.assertRaises(argparse.Argum=
entTypeError):
+                lava_jobs.safe_url(url)
+
+    def test_check_values_rejects_indicators(self):
+        for value in ("*a", "&a", "!x", "[a]", "{a}", "|x", ">x", "@x", "%=
x", "'x", " x"):
+            with self.subTest(value=3Dvalue), self.assertRaises(ValueError=
):
+                lava_jobs.check_values({"name": value})
+
+    def test_check_values_leading_dash(self):
+        for value in ("-", "- x", "`x"):
+            with self.subTest(value=3Dvalue), self.assertRaises(ValueError=
):
+                lava_jobs.check_values({"name": value})
+        lava_jobs.check_values({"name": "-broken"})
+
+    def test_check_values_rejects_comment_after_tab(self):
+        with self.assertRaises(ValueError):
+            lava_jobs.check_values({"name": "a\t#b"})
+
+    def test_check_values_rejects_text_read_as_null_or_boolean(self):
+        for value in ("yes", "no", "true", "null", "~"):
+            with self.subTest(value=3Dvalue), self.assertRaises(ValueError=
):
+                lava_jobs.check_values({"name": value})
+        lava_jobs.check_values({"name": "2", "other": ""})
+
+    def test_check_values_rejects_lists_and_mappings(self):
+        for value in (["a"], {"a": 1}):
+            with self.subTest(value=3Dvalue), self.assertRaises(ValueError=
):
+                lava_jobs.check_values({"name": value})
+        lava_jobs.check_values({"a": None, "b": True, "c": 2})
+
+    def test_empty_keys_of_jobs_yml_are_empty(self):
+        text =3D "flash_devices:\ndefaults:\n  targets: [qemu-arm]\n  valu=
es:\ntests:\n"
+        with mock.patch.object(lava_jobs, "load_yaml",
+                               return_value=3D__import__("yaml").safe_load=
(text)):
+            config =3D lava_jobs.load_config()
+        self.assertEqual((config["flash_devices"], config["values"], confi=
g["tests"]),
+                         ({}, {}, {}))
+
+    def test_broken_jobs_yml_exits_with_a_message(self):
+        with mock.patch.object(lava_jobs, "load_yaml", return_value=3D{"te=
sts": {}}), \
+                self.assertRaises(SystemExit) as cm:
+            lava_jobs.load_config()
+        self.assertIn("cannot read", str(cm.exception))
+
+    def test_output_filename_rejects_bad_placeholder(self):
+        with mock.patch.object(lava_jobs, "job_spec",
+                               return_value=3D{"output_name": "{nope}.yml"=
}), \
+                self.assertRaises(ValueError):
+            lava_jobs.output_filename("kernel-panic", "qemu-amd64")
+
+    def test_flash_devices_come_from_jobs_yml(self):
+        self.assertEqual(dict(lava_jobs.FLASH_DEVICES), {"x86-uefi": "mcom=
"})
+        for target, device in lava_jobs.FLASH_DEVICES.items():
+            with self.subTest(target=3Dtarget):
+                v =3D lava_jobs.build_variables(target, "trixie", "br", "3=
0")
+                self.assertEqual((v["platform"], v["device"]), ("flash", d=
evice))
+        v =3D lava_jobs.build_variables("qemu-arm", "trixie", "br", "30")
+        self.assertEqual((v["platform"], v["device"]), ("qemu", "qemu"))
+
+    def test_default_targets_are_written_in_jobs_yml(self):
+        self.assertEqual(lava_jobs.DEFAULT_TARGETS, ("qemu-amd64", "qemu-a=
rm64", "qemu-arm"))
+        self.assertTrue(lava_jobs.is_supported("kernel-panic", "qemu-arm")=
)
+        self.assertFalse(lava_jobs.is_supported("kernel-panic", "x86-uefi"=
))
+
+    def test_another_flash_device_uses_the_blocks_of_its_device(self):
+        devices =3D dict(lava_jobs.FLASH_DEVICES, **{"other-board": "mcom"=
})
+        with mock.patch.dict(lava_jobs.FLASH_DEVICES, devices):
+            self.assertIn("other-board", lava_jobs.all_targets())
+            v =3D lava_jobs.build_variables("other-board", "trixie", "br",=
 "30")
+            for test in ("IEC", "secure-boot", "swupdate"):
+                with self.subTest(test=3Dtest):
+                    job =3D lava_jobs.build_job(test, "other-board", v)
+                    self.assertEqual(job["device_type"], "mcom-mtda")
+                    self.assertEqual(job["job_name"], f"mtda-mcom-{test}")
+                    text =3D "\n".join(all_strings(job))
+                    self.assertIn("/br/other-board/", text)
+                    self.assertIn("-other-board.", text)
+                    self.assertNotIn("x86-uefi", text)
+            self.assertFalse(lava_jobs.is_supported("kernel-panic", "other=
-board"))
+
+    def test_flash_device_without_blocks_is_an_error(self):
+        with mock.patch.dict(lava_jobs.FLASH_DEVICES, {"new-board": "nodev=
ice"}):
+            v =3D lava_jobs.build_variables("new-board", "trixie", "br", "=
30")
+            with self.assertRaises(jinja2.exceptions.TemplateNotFound):
+                lava_jobs.build_job("IEC", "new-board", v)
+
+    def test_test_function_is_not_set_in_jobs_yml(self):
+        text =3D (lava_jobs.TEMPLATES_DIR / "jobs.yml").read_text().split(=
"tests:")[1]
+        self.assertNotIn("test_function", text)
+
+    def test_is_supported_targets(self):
+        qemu =3D {"qemu-amd64", "qemu-arm64", "qemu-arm"}
+        for test, expected in (("IEC", qemu | {"x86-uefi"}), ("swupdate-co=
rrupt-swu", qemu),
+                               ("kernel-panic", qemu),
+                               ("initramfs-crash", {"qemu-amd64"}),
+                               ("secure-boot-mismatch-keys", {"qemu-amd64"=
})):
+            with self.subTest(test=3Dtest):
+                self.assertEqual(
+                    {t for t in lava_jobs.TARGETS if lava_jobs.is_supporte=
d(test, t)}, expected)
+
+    def test_no_anchor_for_targets(self):
+        self.assertNotIn("&with_mcom", (lava_jobs.TEMPLATES_DIR / "jobs.ym=
l").read_text())
+
+    def test_no_legacy_assembly_helpers(self):
+        for name in ("assemble", "find_empty_steps", "add_steps", "job_blo=
cks",
+                     "replace_in_strings", "rewrite_texts", "add_firmware"=
,
+                     "tmpfs_deploy", "defer", "fill_deferred"):
+            self.assertFalse(hasattr(lava_jobs, name), name)
+
+    def test_iec_and_secure_boot_use_templates(self):
+        for test, template in (("IEC", "iec"), ("secure-boot", "secure_boo=
t")):
+            with self.subTest(test=3Dtest):
+                spec =3D lava_jobs.job_spec(test)
+                self.assertEqual(spec["template"], template)
+                self.assertNotIn("blocks", spec)
+                self.assertNotIn("blocks", str(spec.get("per_arch", {})))
+
+    def test_firmware_variable_only_for_arm_targets(self):
+        for target, expected in (("qemu-arm64", True), ("qemu-arm", True),
+                                 ("qemu-amd64", False), ("x86-uefi", False=
)):
+            with self.subTest(target=3Dtarget):
+                v =3D lava_jobs.build_variables(target, "trixie", "next", =
"30")
+                self.assertIs(v["firmware"], expected)
+
+    def test_firmware_image_in_tmpfs_deploy(self):
+        for target in ("qemu-arm64", "qemu-arm"):
+            for test in ("swupdate", "secure-boot-unsigned-kernel"):
+                with self.subTest(target=3Dtarget, test=3Dtest):
+                    v =3D lava_jobs.build_variables(target, "trixie", "nex=
t", "30")
+                    job =3D lava_jobs.build_job(test, target, v)
+                    deploy =3D [a["deploy"] for a in job["actions"]
+                              if a.get("deploy", {}).get("to") =3D=3D "tmp=
fs"][0]
+                    fw =3D deploy["images"]["firmware"]
+                    self.assertEqual(fw["image_arg"], "-bios {firmware}")
+                    self.assertTrue(fw["url"].endswith(f"/next/{target}/fi=
rmware.bin"))
+
+    def test_no_python_firmware_code(self):
+        self.assertFalse(hasattr(lava_jobs, "add_firmware"))
+        self.assertFalse(hasattr(lava_jobs, "tmpfs_deploy"))
+
+    def test_load_fragment_corrupt_rootfs_keeps_shell_vars(self):
+        v =3D lava_jobs.build_variables("qemu-arm64", "trixie", "next", "3=
0")
+        steps =3D lava_jobs.load_fragment("corrupt_rootfs", v)
+        text =3D "\n".join(str(s) for s in steps)
+        self.assertIn("${rootfs_start}", text)
+        self.assertIn("trixie-qemu-arm64", text)
+
+    def test_write_job_roundtrip(self):
+        job =3D {"z": 1, "a": "x" * 500}
+        with tempfile.TemporaryDirectory() as d:
+            path =3D pathlib.Path(d) / "job.yml"
+            lava_jobs.write_job(job, path)
+            self.assertEqual(lava_jobs.load_yaml(path), job)
+            self.assertEqual(len(path.read_text().splitlines()), 2)
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_fragments.py b/tests/lava_gener=
ator/test_lava_fragments.py
new file mode 100644
index 00000000..432a5f03
--- /dev/null
+++ b/tests/lava_generator/test_lava_fragments.py
@@ -0,0 +1,126 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests for the YAML fragments and their Jinja2 rendering."""
+
+import pathlib
+import re
+import sys
+import unittest
+from unittest import mock
+
+import jinja2
+import jinja2.meta
+import yaml
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import TEMPLATES, lava_jobs, variables  # noqa: E40=
2
+
+
+GENERATOR_VARIABLES =3D (
+    "branch", "distribution", "project_url", "architecture", "imageargs",
+    "context_architecture", "test_function", "updatestate", "job_title",
+    "start_monitor", "end_monitor", "artifact", "IEC_TEST_TIMEOUT_MINUTES"=
,
+    "disk", "efi_name", "swu_suffix", "overlay",
+    "start_message", "confirm_command", "firmware", "platform", "device",
+    "steps", "reboot_without_confirm", "second_boot", "secure_boot",
+    "image_url", "boot_timeout", "boot_message", "downloaded", "test_numbe=
r",
+    "inline_name",
+)
+JOBS_YML =3D TEMPLATES / "jobs.yml"
+# ${name} forms in fragments that are shell variables, not placeholders.
+SHELL_VARIABLES =3D ("file", "offset", "rootfs_start", "rootfs_start_secto=
r")
+DUMMY =3D {name: "x" for name in GENERATOR_VARIABLES} | {"steps": "corrupt=
_swu"}
+
+
+def fragment_files():
+    files =3D []
+    for sub in ("blocks", "steps"):
+        files +=3D sorted((TEMPLATES / sub).rglob("*.yml.j2"))
+    return files
+
+
+class FragmentTests(unittest.TestCase):
+    def test_all_fragments_parse_after_rendering(self):
+        files =3D fragment_files()
+        self.assertTrue(files, "no fragments found")
+        for f in files:
+            kind_dir =3D TEMPLATES / f.relative_to(TEMPLATES).parts[0]
+            name =3D f.relative_to(kind_dir).as_posix().removesuffix(".yml=
.j2")
+            with self.subTest(fragment=3Dname):
+                text =3D lava_jobs.render_fragment(name, DUMMY)
+                self.assertIsNotNone(yaml.safe_load(text))
+
+    def test_render_replaces_variable(self):
+        text =3D lava_jobs.render_fragment("header/qemu", DUMMY | variable=
s("qemu-amd64"))
+        self.assertIn("arch: amd64", text)
+
+    def test_undefined_variable_raises(self):
+        with self.assertRaises(jinja2.exceptions.UndefinedError) as cm:
+            lava_jobs.load_fragment("header/qemu", {})
+        self.assertIn("is undefined", str(cm.exception))
+
+    def test_shell_variables_untouched(self):
+        v =3D variables("qemu-amd64")
+        self.assertIn("${rootfs_start_sector}", lava_jobs.render_fragment(=
"corrupt_rootfs", v))
+        self.assertIn("${rootfs_start}", lava_jobs.render_fragment("corrup=
t_rootfs", v))
+        self.assertIn("${file}", lava_jobs.render_fragment("corrupt_swu_ar=
tifact", v))
+
+    def test_shell_hash_brace_is_not_a_comment(self):
+        out =3D lava_jobs.ENV.from_string("n=3D${#arr} {{ a }}").render(a=
=3D1)
+        self.assertEqual(out, "n=3D${#arr} 1")
+
+    def test_q_filter_round_trips(self):
+        for value in ("a: b", "a #b", "- x", "*x", "@x", "{x}", 'x"y', "it=
's",
+                      "a\\b", "%x", ""):
+            with self.subTest(value=3Dvalue):
+                text =3D lava_jobs.ENV.from_string("{{ v | q }}").render(v=
=3Dvalue)
+                self.assertEqual(yaml.safe_load("k: " + text), {"k": value=
})
+
+    def test_template_in_both_dirs_is_an_error(self):
+        with mock.patch.object(pathlib.Path, "exists", return_value=3DTrue=
):
+            with self.assertRaises(ValueError):
+                lava_jobs.load_fragment("header/qemu", DUMMY)
+
+    def test_missing_template_raises(self):
+        with self.assertRaises(FileNotFoundError):
+            lava_jobs.load_fragment("no_such_fragment", DUMMY)
+
+    def test_no_jinja_comments_in_fragments(self):
+        for f in fragment_files():
+            with self.subTest(fragment=3Df.name):
+                self.assertNotIn("<#", f.read_text())
+
+    def test_templates_use_only_known_variables(self):
+        files =3D fragment_files() + sorted((TEMPLATES / "jobs").glob("*.y=
ml.j2"))
+        for f in files:
+            with self.subTest(template=3Df.relative_to(TEMPLATES).as_posix=
()):
+                text =3D f.read_text()
+                tree =3D lava_jobs.ENV.parse(text)
+                names =3D jinja2.meta.find_undeclared_variables(tree)
+                self.assertEqual(names - set(GENERATOR_VARIABLES), set())
+                shell =3D set(re.findall(r"\$\{(\w+)\}", text))
+                self.assertEqual(shell - set(SHELL_VARIABLES), set())
+
+    def test_every_default_value_is_a_known_variable(self):
+        self.assertEqual(set(lava_jobs.DEFAULT_VALUES) - set(GENERATOR_VAR=
IABLES), set())
+
+    def test_templates_without_flash_branch_have_no_flash_target(self):
+        for test, spec in lava_jobs.load_jobs().items():
+            source =3D (TEMPLATES / "jobs" / f"{spec['template']}.yml.j2")=
.read_text()
+            with self.subTest(test=3Dtest):
+                if 'platform =3D=3D "flash"' not in source:
+                    self.assertFalse(spec.get("also_on_flash"))
+                    self.assertEqual(
+                        set(spec.get("targets", [])) & set(lava_jobs.FLASH=
_DEVICES), set())
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_mcom_jobs.py b/tests/lava_gener=
ator/test_lava_mcom_jobs.py
new file mode 100644
index 00000000..8161da5a
--- /dev/null
+++ b/tests/lava_generator/test_lava_mcom_jobs.py
@@ -0,0 +1,123 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests for the MCOM jobs and the IEC test block."""
+
+import pathlib
+import sys
+import tempfile
+from unittest import mock
+import unittest
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import all_strings, lava_jobs  # noqa: E402
+
+
+QEMU_TARGETS =3D ("qemu-amd64", "qemu-arm64", "qemu-arm")
+
+
+def mcom_variables(iec_timeout=3D"30"):
+    return lava_jobs.build_variables("x86-uefi", "trixie", "br", iec_timeo=
ut)
+
+
+def _tests_of(job):
+    return [a["test"] for a in job["actions"] if "test" in a]
+
+
+class McomJobTests(unittest.TestCase):
+    def test_mcom_wic_images_are_zstd(self):
+        seen =3D 0
+        for test in lava_jobs.load_jobs():
+            if not lava_jobs.is_supported(test, "x86-uefi"):
+                continue
+            job =3D lava_jobs.build_job(test, "x86-uefi", mcom_variables()=
)
+            for action in job["actions"]:
+                for image in action.get("deploy", {}).get("images", {}).va=
lues():
+                    if ".wic" in image["url"]:
+                        seen +=3D 1
+                        with self.subTest(test=3Dtest):
+                            self.assertTrue(image["url"].endswith(".wic.zs=
t"))
+        self.assertGreater(seen, 0)
+
+    def test_mcom_iec_has_timeout(self):
+        job =3D lava_jobs.build_job("IEC", "x86-uefi", mcom_variables("45"=
))
+        self.assertEqual(_tests_of(job)[0]["timeout"]["minutes"], 45)
+
+    def test_mcom_job_name_contains_test_function(self):
+        for test in ("IEC", "secure-boot", "swupdate"):
+            with self.subTest(test=3Dtest):
+                job =3D lava_jobs.build_job(test, "x86-uefi", mcom_variabl=
es())
+                self.assertEqual(job["job_name"], f"mtda-mcom-{test}")
+                self.assertEqual(job["device_type"], "mcom-mtda")
+
+    def test_mcom_swupdate_updatestate_2(self):
+        job =3D lava_jobs.build_job("swupdate", "x86-uefi", mcom_variables=
())
+        text =3D "\n".join(all_strings(job))
+        self.assertIn(") =3D 2 ]", text)
+
+    def test_mcom_swupdate_deploys_swu_first(self):
+        job =3D lava_jobs.build_job("swupdate", "x86-uefi", mcom_variables=
())
+        deploys =3D [a["deploy"] for a in job["actions"] if "deploy" in a]
+        self.assertEqual([d["to"] for d in deploys], ["downloads", "flashe=
r"])
+        self.assertTrue(deploys[0]["images"]["image"]["url"].endswith(
+            "/br/x86-uefi/cip-core-image-security-cip-core-trixie-x86-uefi=
.swu"))
+        self.assertIn("deploy", job["actions"][0])
+
+    def test_mcom_overlay_renamed_for_swupdate_only(self):
+        for test, overlay in (("swupdate", "overlay-2.1.1.4"),
+                              ("IEC", "overlay-1.1.1.4"),
+                              ("secure-boot", "overlay-1.1.1.4")):
+            with self.subTest(test=3Dtest):
+                job =3D lava_jobs.build_job(test, "x86-uefi", mcom_variabl=
es())
+                text =3D "\n".join(all_strings(job))
+                self.assertIn(f"--output {overlay}.tar.gz", text)
+
+    def test_mcom_secure_boot_checks_kernel_start_message(self):
+        job =3D lava_jobs.build_job("secure-boot", "x86-uefi", mcom_variab=
les())
+        boot =3D job["actions"][-1]["boot"]
+        self.assertEqual(boot["parameters"]["kernel-start-message"],
+                         "EFI stub: UEFI Secure Boot is enabled.")
+
+    def test_mcom_has_no_firmware(self):
+        for test in ("IEC", "secure-boot", "swupdate"):
+            with self.subTest(test=3Dtest):
+                job =3D lava_jobs.build_job(test, "x86-uefi", mcom_variabl=
es())
+                self.assertNotIn("firmware.bin", "\n".join(all_strings(job=
)))
+
+    def test_mcom_unsupported_test_writes_nothing(self):
+        with tempfile.TemporaryDirectory() as d, mock.patch("sys.stderr"):
+            rc =3D lava_jobs.main(["--test", "kernel-panic", "--target", "=
x86-uefi",
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, lava_jobs.EXIT_UNSUPPORTED)
+            self.assertEqual(list(pathlib.Path(d).iterdir()), [])
+
+    def test_main_writes_mcom_job(self):
+        with tempfile.TemporaryDirectory() as d:
+            rc =3D lava_jobs.main(["--test", "IEC", "--target", "x86-uefi"=
,
+                                 "--release", "trixie", "--branch", "br",
+                                 "--iec-timeout", "30", "--out", d])
+            self.assertEqual(rc, 0)
+            out =3D pathlib.Path(d) / "IEC_x86-uefi.yml"
+            self.assertEqual(lava_jobs.load_yaml(out)["device_type"], "mco=
m-mtda")
+
+    def test_qemu_iec_has_test_block(self):
+        for target in QEMU_TARGETS:
+            with self.subTest(target=3Dtarget):
+                variables =3D lava_jobs.build_variables(target, "trixie", =
"br", "45")
+                job =3D lava_jobs.build_job("IEC", target, variables)
+                tests =3D _tests_of(job)
+                self.assertEqual(tests[-1]["timeout"]["minutes"], 45)
+                self.assertEqual(tests[-1]["definitions"][0]["name"],
+                                 "Security-Testcases")
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_qemu_jobs.py b/tests/lava_gener=
ator/test_lava_qemu_jobs.py
new file mode 100644
index 00000000..57fc85f5
--- /dev/null
+++ b/tests/lava_generator/test_lava_qemu_jobs.py
@@ -0,0 +1,240 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests for the QEMU LAVA jobs and the generator command line."""
+
+import pathlib
+import sys
+import re
+import unittest
+
+import yaml
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import all_strings, build, lava_jobs, variables  # =
noqa: E402
+
+
+def monitor(job):
+    tests =3D [a["test"] for a in job["actions"] if "test" in a]
+    return tests[-1]["monitors"][0]
+
+
+def postprocess_steps(job):
+    return job["actions"][1]["deploy"]["postprocess"]["docker"]["steps"]
+
+
+def supported_jobs(targets):
+    for test in lava_jobs.load_jobs():
+        for target in targets:
+            if lava_jobs.is_supported(test, target):
+                yield test, target, build(test, target)
+
+
+class QemuJobTests(unittest.TestCase):
+    def test_deploy_images_are_zstd(self):
+        """Every wic image downloaded over http is zstd compressed."""
+        seen =3D 0
+        for test, target, job in supported_jobs(lava_jobs.QEMU_TARGETS):
+            for action in job["actions"]:
+                images =3D action.get("deploy", {}).get("images", {})
+                for name, image in images.items():
+                    url =3D image["url"]
+                    if ".wic" not in url or url.startswith("downloads://")=
:
+                        continue
+                    seen +=3D 1
+                    with self.subTest(test=3Dtest, target=3Dtarget, image=
=3Dname):
+                        self.assertTrue(url.endswith(".wic.zst"), url)
+                        self.assertEqual(image.get("compression"), "zstd")
+        self.assertGreater(seen, 0)
+
+    def test_unsigned_kernel_amd64_monitors(self):
+        mon =3D monitor(build("secure-boot-unsigned-kernel", "qemu-amd64")=
)
+        self.assertEqual(mon["end"], "Access Denied")
+        self.assertEqual(mon["start"], "Cannot load specified kernel image=
")
+        self.assertEqual(mon["name"], "corrupted-linux-image")
+
+    def test_unsigned_kernel_arm64_uses_vda_and_firmware(self):
+        job =3D build("secure-boot-unsigned-kernel", "qemu-arm64")
+        text =3D "\n".join(postprocess_steps(job))
+        self.assertIn("/dev/vda2", text)
+        self.assertNotIn("sda", text)
+        deploys =3D [a["deploy"] for a in job["actions"] if "deploy" in a]
+        self.assertIn("firmware", deploys[-1]["images"])
+        self.assertEqual(monitor(job)["end"], "Application failed")
+
+    def test_unsigned_bootloader_arm_uses_bootarm_efi(self):
+        job =3D build("secure-boot-unsigned-bootloader", "qemu-arm")
+        text =3D "\n".join(postprocess_steps(job))
+        self.assertIn("bootarm.efi", text)
+        self.assertNotIn("bootx64.efi", text)
+        self.assertIn("/dev/vda1", text)
+
+    def test_kernel_panic_updatestate_3_and_broken_swu(self):
+        job =3D build("kernel-panic", "qemu-amd64")
+        text =3D "\n".join(all_strings(job))
+        self.assertIn(") =3D 3 ]", text)
+        self.assertNotIn(") =3D 2 ]", text)
+        self.assertIn("-broken.swu", text)
+        self.assertIn("Kernel panic - not syncing: sysrq triggered crash",=
 text)
+        self.assertEqual(job["job_name"], "qemu-amd64 kernel-panic_rollbac=
k_testing")
+        self.assertEqual(lava_jobs.output_filename("kernel-panic", "qemu-a=
md64"),
+                         "kernel-panic_qemu-amd64.yml")
+
+    def test_kernel_panic_every_update_url_is_broken(self):
+        urls =3D [s for s in all_strings(build("kernel-panic", "qemu-amd64=
"))
+                if ".swu" in s]
+        self.assertTrue(urls)
+        for url in urls:
+            self.assertIn("-broken.swu", url)
+
+    def test_other_swupdate_tests_use_plain_swu(self):
+        for test, target in (("swupdate", "qemu-arm64"), ("initramfs-crash=
", "qemu-amd64")):
+            with self.subTest(test=3Dtest):
+                text =3D "\n".join(all_strings(build(test, target)))
+                self.assertNotIn("-broken", text)
+
+    def test_swupdate_tests_use_templates_without_block_lists(self):
+        expected =3D {
+            "swupdate": "swupdate", "kernel-panic": "swupdate",
+            "initramfs-crash": "swupdate",
+            "swupdate-reboot-without-confirm": "swupdate",
+            "swupdate-corrupt-swu": "swupdate_negative",
+            "swupdate-corrupt-swu-artifact": "swupdate_negative",
+            "swupdate-apply-same-image-swu": "swupdate_negative",
+        }
+        for test, template in expected.items():
+            with self.subTest(test=3Dtest):
+                spec =3D lava_jobs.job_spec(test)
+                self.assertEqual(spec["template"], template)
+                self.assertNotIn("blocks", spec)
+                self.assertNotIn("blocks", str(spec.get("per_arch", {})))
+                self.assertNotIn("steps", spec)
+
+    def test_negative_steps_come_from_the_steps_file(self):
+        for test, name in (("swupdate-corrupt-swu", "corrupt_swu"),
+                           ("swupdate-corrupt-swu-artifact", "corrupt_swu_=
artifact"),
+                           ("swupdate-apply-same-image-swu", "same_uuid"))=
:
+            with self.subTest(test=3Dtest):
+                job =3D build(test, "qemu-amd64")
+                steps =3D [a for a in job["actions"] if "test" in a][-1]["=
test"][
+                    "definitions"][0]["repository"]["run"]["steps"]
+                expected =3D lava_jobs.load_fragment(name, variables("qemu=
-amd64"))
+                self.assertEqual(steps, expected)
+
+    def test_reboot_without_confirm_block_only_there(self):
+        for test, wanted in (("swupdate", False), ("swupdate-reboot-withou=
t-confirm", True)):
+            with self.subTest(test=3Dtest):
+                text =3D "\n".join(all_strings(build(test, "qemu-amd64")))
+                self.assertIs("kernel: C:BOOT0:linux.efi" in text, wanted)
+
+    def test_secure_boot_negative_tests_use_a_template(self):
+        for test in ("secure-boot-unsigned-kernel", "secure-boot-unsigned-=
bootloader",
+                     "secure-boot-corrupt-rootfs", "secure-boot-mismatch-k=
eys"):
+            with self.subTest(test=3Dtest):
+                spec =3D lava_jobs.job_spec(test)
+                self.assertEqual(spec["template"], "secure_boot_negative")
+                self.assertNotIn("blocks", spec)
+                self.assertNotIn("steps", spec)
+                self.assertIn("steps", spec["values"])
+
+    def test_postprocess_steps_come_from_the_steps_file(self):
+        for test, name in (("secure-boot-unsigned-kernel", "unsigned_kerne=
l"),
+                           ("secure-boot-corrupt-rootfs", "corrupt_rootfs"=
),
+                           ("secure-boot-mismatch-keys", "no_postprocess")=
):
+            with self.subTest(test=3Dtest):
+                values =3D lava_jobs.job_variables(
+                    lava_jobs.job_spec(test), "qemu-amd64", variables("qem=
u-amd64"))
+                job =3D build(test, "qemu-amd64")
+                self.assertEqual(postprocess_steps(job), lava_jobs.load_fr=
agment(name, values))
+
+    def test_kernel_panic_start_message(self):
+        text =3D "\n".join(all_strings(build("kernel-panic", "qemu-amd64")=
))
+        self.assertIn("Kernel panic - not syncing: sysrq triggered crash",=
 text)
+        self.assertNotIn("kernel: C:BOOT1:linux.efi", text)
+
+    def test_initramfs_crash_start_message(self):
+        text =3D "\n".join(all_strings(build("initramfs-crash", "qemu-amd6=
4")))
+        self.assertIn("Can't open verity rootfs - continuing will lead to =
a broken trust chain!",
+                      text)
+        self.assertNotIn("kernel: C:BOOT1:linux.efi", text)
+
+    def test_defaults_are_kept_by_plain_swupdate(self):
+        text =3D "\n".join(all_strings(build("swupdate", "qemu-amd64")))
+        self.assertIn("kernel: C:BOOT1:linux.efi", text)
+        self.assertIn("bg_setenv -c", text)
+        self.assertNotIn("dd if=3D/dev/urandom", text)
+
+    def test_jobs_yml_has_no_replace_rules(self):
+        jobs_text =3D (lava_jobs.TEMPLATES_DIR / "jobs.yml").read_text()
+        self.assertNotIn("replace", jobs_text.split("tests:")[1])
+        self.assertFalse(hasattr(lava_jobs, "rewrite_texts"))
+
+    def test_initramfs_crash_corrupts_the_partition_after_the_update(self)=
:
+        job =3D build("initramfs-crash", "qemu-amd64")
+        tests =3D [a["test"]["definitions"][0]["repository"]["run"]["steps=
"]
+                 for a in job["actions"] if "test" in a]
+        self.assertIn("swupdate -l 5 -d", tests[0][0])
+        self.assertEqual(tests[1], ["dd if=3D/dev/urandom of=3D/dev/sda5 b=
s=3D512 count=3D1"])
+        self.assertNotIn("-broken.swu", "\n".join(all_strings(job)))
+
+    def test_corrupt_partition_uses_the_disk_value(self):
+        text =3D lava_jobs.render_fragment("corrupt_partition", {"disk": "=
vda"})
+        self.assertIn("of=3D/dev/vda5", text)
+
+    def test_failed_swupdate_fails_the_job(self):
+        for test in ("swupdate", "kernel-panic", "initramfs-crash",
+                     "swupdate-reboot-without-confirm"):
+            with self.subTest(test=3Dtest):
+                steps =3D [s for s in all_strings(build(test, "qemu-amd64"=
))
+                         if s.startswith("swupdate -l 5 -d")]
+                self.assertTrue(steps)
+                for step in steps:
+                    self.assertTrue(step.endswith('|| lava-test-raise "Fai=
l job"'), step)
+
+    def test_mismatch_keys_swaps_ovmf_distro(self):
+        for release, keys in (("trixie", "bookworm"), ("bookworm", "trixie=
")):
+            with self.subTest(release=3Drelease):
+                job =3D build("secure-boot-mismatch-keys", "qemu-amd64", r=
elease)
+                text =3D "\n".join(all_strings(job))
+                self.assertIn(f"{keys}-ovmf", text)
+                self.assertNotIn(f"{release}-ovmf", text)
+                self.assertEqual(postprocess_steps(job), ["echo 'no postpr=
ocess steps'"])
+
+    def test_reboot_without_confirm_replaces_bg_setenv(self):
+        job =3D build("swupdate-reboot-without-confirm", "qemu-arm")
+        text =3D "\n".join(all_strings(job))
+        self.assertNotIn("bg_setenv -c", text)
+        self.assertIn("echo No update confirm", text)
+        self.assertIn("kernel: C:BOOT0:linux.efi", text)
+
+    def test_no_unreplaced_placeholders_for_all_tests(self):
+        for test in lava_jobs.load_jobs():
+            for target in lava_jobs.TARGETS:
+                with self.subTest(test=3Dtest, target=3Dtarget):
+                    if not lava_jobs.is_supported(test, target):
+                        continue
+                    job =3D build(test, target)
+                    text =3D yaml.safe_dump(job)
+                    self.assertNotIn("{{", text)
+                    self.assertIsNone(re.search(r"#[A-Za-z_-]+#", text))
+
+    def test_check_ustate_step_uses_updatestate(self):
+        path =3D lava_jobs.TEMPLATES_DIR / "blocks" / "test" / "swupdate_c=
heck_ustate.yml.j2"
+        self.assertIn(") =3D {{ updatestate }} ]", path.read_text())
+        self.assertFalse(hasattr(lava_jobs, "set_update_state"))
+
+    def test_updatestate_only_set_in_values(self):
+        for name, spec in lava_jobs.load_jobs().items():
+            with self.subTest(test=3Dname):
+                self.assertNotIn("updatestate", spec)
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/lava_generator/test_lava_quoting.py b/tests/lava_generat=
or/test_lava_quoting.py
new file mode 100644
index 00000000..c8c46216
--- /dev/null
+++ b/tests/lava_generator/test_lava_quoting.py
@@ -0,0 +1,103 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+"""Tests that values written with the q filter survive as YAML."""
+
+import pathlib
+import re
+import sys
+import unittest
+
+sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
+
+from lava_test_helpers import lava_jobs, variables  # noqa: E402
+
+# Variables that are a whole YAML value (or the whole job name) in the tem=
plates.
+QUOTED_VARIABLES =3D tuple(sorted(lava_jobs.QUOTED_VALUES))
+NASTY =3D ['a: b #c "d" - {e} \'f\' *g @h', "- x", "*x", "{x}", "%x", "x: =
y"]
+
+
+def replace_in(node, old, new):
+    if isinstance(node, dict):
+        return {k: replace_in(v, old, new) for k, v in node.items()}
+    if isinstance(node, list):
+        return [replace_in(v, old, new) for v in node]
+    if isinstance(node, str):
+        return node.replace(old, new)
+    return node
+
+
+def render(test, target, **override):
+    spec =3D lava_jobs.job_spec(test)
+    values =3D lava_jobs.job_variables(spec, target, variables(target))
+    values.update(override)
+    return lava_jobs.render_job(spec, values)
+
+
+class QuotingTests(unittest.TestCase):
+    def test_variables_written_with_q_are_declared(self):
+        used =3D set()
+        for path in lava_jobs.TEMPLATES_DIR.rglob("*/*.yml.j2"):
+            for expr in re.findall(r"\{\{([^}]*)\|\s*q\s*\}\}", path.read_=
text()):
+                used |=3D set(re.findall(r"\b[A-Za-z_]\w*\b", re.sub(r'"[^=
"]*"', "", expr)))
+        # A value passed to the boot_message parameter is written with q t=
here.
+        for path in lava_jobs.TEMPLATES_DIR.rglob("*/*.yml.j2"):
+            used |=3D set(re.findall(r"boot_message=3D([A-Za-z_]\w*)", pat=
h.read_text()))
+        # architecture is part of the job name; it is one of lava_jobs.TAR=
GETS.
+        self.assertEqual(used - lava_jobs.QUOTED_VALUES - {"architecture"}=
, set())
+        self.assertEqual(lava_jobs.QUOTED_VALUES - used, set())
+
+    def test_plain_values_with_yaml_syntax_are_rejected(self):
+        for name in ("confirm_command", "updatestate", "artifact", "efi_na=
me"):
+            for value in ("echo a #b", "echo a: b", 'echo "a"', "a\\b", "a=
\nb"):
+                with self.subTest(name=3Dname, value=3Dvalue):
+                    values =3D {name: value}
+                    with self.assertRaises(ValueError):
+                        lava_jobs.check_values(values)
+
+    def test_current_values_are_accepted(self):
+        for test in lava_jobs.load_jobs():
+            for target in lava_jobs.TARGETS:
+                if lava_jobs.is_supported(test, target):
+                    lava_jobs.job_variables(lava_jobs.job_spec(test), targ=
et, variables(target))
+
+    def test_values_cannot_override_checked_variables(self):
+        spec =3D {"values": {"branch": "x"}}
+        with self.assertRaises(ValueError):
+            lava_jobs.job_variables(spec, "qemu-amd64", variables("qemu-am=
d64"))
+
+    def test_quoted_values_come_out_verbatim(self):
+        for test in lava_jobs.load_jobs():
+            for target in lava_jobs.TARGETS:
+                if not lava_jobs.is_supported(test, target):
+                    continue
+                marked =3D {name: f"MARK{name}MARK" for name in QUOTED_VAR=
IABLES}
+                reference =3D render(test, target, **marked)
+                for nasty in NASTY:
+                    with self.subTest(test=3Dtest, target=3Dtarget, value=
=3Dnasty):
+                        expected =3D reference
+                        for name, mark in marked.items():
+                            expected =3D replace_in(expected, mark, nasty)
+                        actual =3D render(test, target, **{n: nasty for n =
in marked})
+                        self.assertEqual(actual, expected)
+
+    def test_every_quoted_variable_is_used_somewhere(self):
+        text =3D ""
+        for test in lava_jobs.load_jobs():
+            for target in lava_jobs.TARGETS:
+                if lava_jobs.is_supported(test, target):
+                    marks =3D {n: f"MARK{n}MARK" for n in QUOTED_VARIABLES=
}
+                    text +=3D str(render(test, target, **marks))
+        for name in QUOTED_VARIABLES:
+            with self.subTest(name=3Dname):
+                self.assertIn(f"MARK{name}MARK", text)
+
+
+if __name__ =3D=3D "__main__":
+    unittest.main()
diff --git a/tests/templates/blocks/boot/login.yml.j2 b/tests/templates/blo=
cks/boot/login.yml.j2
new file mode 100644
index 00000000..0a7e9964
--- /dev/null
+++ b/tests/templates/blocks/boot/login.yml.j2
@@ -0,0 +1,18 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# LOGIN SNIPPET of the boot blocks
+prompts: ["root@demo:~#"]
+auto_login:
+  login_prompt: "demo login:"
+  username: "root"
+  password_prompt: "Password:"
+  password: "CIPsecurity@123"
+  login_commands:
+    - if mountpoint /home; then mount -o remount,exec /home; else mount -o=
 remount,exec /var; fi
diff --git a/tests/templates/blocks/boot/mcom.yml.j2 b/tests/templates/bloc=
ks/boot/mcom.yml.j2
new file mode 100644
index 00000000..73af4c0d
--- /dev/null
+++ b/tests/templates/blocks/boot/mcom.yml.j2
@@ -0,0 +1,32 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# BOOT BLOCK
+# Parameters set by the including job template (default False):
+#   second_boot  boot after the update, no overlay transfer
+#   secure_boot  secure boot positive test, wait for the stub message
+- boot:
+    method: minimal
+    timeout:
+      minutes: 45
+    reset: true
+    failure_retry: 1
+{% filter indent(4, first=3DTrue) %}
+{% include "blocks/boot/login.yml.j2" %}
+{% endfilter %}
+{% if not second_boot %}
+    transfer_overlay:
+      transfer_method: http
+      download_command: "curl -H 'Connection: close' -v --trace-time --out=
put {{ overlay }}.tar.gz"
+      unpack_command: rm -rf /home/lava; mkdir /home/lava; tar -C /home/la=
va/ -xf
+{% endif %}
+{% if secure_boot %}
+    parameters:
+      kernel-start-message: "EFI stub: UEFI Secure Boot is enabled."
+{% endif %}
diff --git a/tests/templates/blocks/boot/qemu.yml.j2 b/tests/templates/bloc=
ks/boot/qemu.yml.j2
new file mode 100644
index 00000000..f5490b91
--- /dev/null
+++ b/tests/templates/blocks/boot/qemu.yml.j2
@@ -0,0 +1,22 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# BOOT BLOCK
+- boot:
+    timeout:
+      minutes: {{ boot_timeout }}
+    method: qemu
+    media: tmpfs
+{% filter indent(4, first=3DTrue) %}
+{% include "blocks/boot/login.yml.j2" %}
+{% endfilter %}
+{% if boot_message %}
+    parameters:
+      kernel-start-message: {{ boot_message | q }}
+{% endif %}
diff --git a/tests/templates/blocks/boot/qemu_noprompt.yml.j2 b/tests/templ=
ates/blocks/boot/qemu_noprompt.yml.j2
new file mode 100644
index 00000000..90c2bffa
--- /dev/null
+++ b/tests/templates/blocks/boot/qemu_noprompt.yml.j2
@@ -0,0 +1,15 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# BOOT BLOCK (negative tests, no login; the monitor test follows)
+- boot:
+    timeout:
+      minutes: 25
+    method: qemu
+    media: tmpfs
diff --git a/tests/templates/blocks/command/restart_tpm.yml.j2 b/tests/temp=
lates/blocks/command/restart_tpm.yml.j2
new file mode 100644
index 00000000..7bc470ec
--- /dev/null
+++ b/tests/templates/blocks/command/restart_tpm.yml.j2
@@ -0,0 +1,21 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# qemu-swtpm.sock will be gone after soft reboot.
+# So the swtpm socket need to be started again for proper reboot
+# To start the swtpm daemon, first the existing one should be killed
+- command:
+    name: manual_kill
+    timeout:
+          minutes: 1
+# Start the swtpm daemon
+- command:
+    name: start_tpm
+    timeout:
+          minutes: 1
diff --git a/tests/templates/blocks/command/start_tpm.yml.j2 b/tests/templa=
tes/blocks/command/start_tpm.yml.j2
new file mode 100644
index 00000000..004ee005
--- /dev/null
+++ b/tests/templates/blocks/command/start_tpm.yml.j2
@@ -0,0 +1,14 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# ACTION BLOCK
+- command:
+    name: start_tpm
+    timeout:
+          minutes: 20
diff --git a/tests/templates/blocks/deploy/downloads_postprocess.yml.j2 b/t=
ests/templates/blocks/deploy/downloads_postprocess.yml.j2
new file mode 100644
index 00000000..bc7cf224
--- /dev/null
+++ b/tests/templates/blocks/deploy/downloads_postprocess.yml.j2
@@ -0,0 +1,25 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# DEPLOY BLOCK (download and modify image); the commands are in steps/<ste=
ps>.yml
+- deploy:
+    to: downloads
+    timeout:
+      minutes: 30
+    images:
+      system:
+        url: {{ image_url }}.wic.zst
+        compression: zstd
+    postprocess:
+      docker:
+        image: debian:bookworm
+        steps:
+{% filter indent(10, first=3DTrue) %}
+{% include "steps/" ~ steps ~ ".yml.j2" %}
+{% endfilter %}
diff --git a/tests/templates/blocks/deploy/firmware_image.yml.j2 b/tests/te=
mplates/blocks/deploy/firmware_image.yml.j2
new file mode 100644
index 00000000..aff94881
--- /dev/null
+++ b/tests/templates/blocks/deploy/firmware_image.yml.j2
@@ -0,0 +1,14 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# images.firmware of a tmpfs deploy (qemu-arm64, qemu-arm); included with
+# indent by deploy_tmpfs and deploy_tmpfs_downloaded
+firmware:
+  image_arg: -bios {firmware}
+  url: {{ project_url }}/{{ branch }}/{{ architecture }}/firmware.bin
diff --git a/tests/templates/blocks/deploy/mcom.yml.j2 b/tests/templates/bl=
ocks/deploy/mcom.yml.j2
new file mode 100644
index 00000000..8568ac80
--- /dev/null
+++ b/tests/templates/blocks/deploy/mcom.yml.j2
@@ -0,0 +1,17 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# DEPLOY BLOCK
+- deploy:
+    timeout:
+      minutes: 60
+    to: flasher
+    images:
+      image:
+        url: {{ image_url }}.wic.zst
diff --git a/tests/templates/blocks/deploy/mcom_swu.yml.j2 b/tests/template=
s/blocks/deploy/mcom_swu.yml.j2
new file mode 100644
index 00000000..cde2e31d
--- /dev/null
+++ b/tests/templates/blocks/deploy/mcom_swu.yml.j2
@@ -0,0 +1,18 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# DEPLOY BLOCK (.swu to downloads, before the flasher deploy)
+# swupdate -d does not work on M-COM, so the .swu file is deployed to down=
loads
+- deploy:
+    timeout:
+      minutes: 60
+    to: downloads
+    images:
+      image:
+        url: {{ image_url }}.swu
diff --git a/tests/templates/blocks/deploy/swu.yml.j2 b/tests/templates/blo=
cks/deploy/swu.yml.j2
new file mode 100644
index 00000000..46a233f6
--- /dev/null
+++ b/tests/templates/blocks/deploy/swu.yml.j2
@@ -0,0 +1,16 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- deploy:
+    timeout:
+      minutes: 10
+    to: downloads
+    images:
+      image:
+        url: {{ image_url }}{{ swu_suffix }}.swu
diff --git a/tests/templates/blocks/deploy/tmpfs.yml.j2 b/tests/templates/b=
locks/deploy/tmpfs.yml.j2
new file mode 100644
index 00000000..b6357732
--- /dev/null
+++ b/tests/templates/blocks/deploy/tmpfs.yml.j2
@@ -0,0 +1,30 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# DEPLOY BLOCK
+- deploy:
+    timeout:
+      minutes: 30
+    to: tmpfs
+    images:
+      system:
+        image_arg: '-drive file=3D{system},discard=3Dunmap,if=3Dnone,id=3D=
disk,format=3Draw -m 1G -serial mon:stdio
+                    -nographic -netdev user,id=3Dnet,hostfwd=3Dtcp:127.0.0=
.1:22222-:22 -chardev socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
+                    -tpmdev emulator,id=3Dtpm0,chardev=3Dchrtpm {{ imagear=
gs }}'
+{% if downloaded %}
+        url: downloads://cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.wic
+{% else %}
+        url: {{ image_url }}.wic.zst
+        compression: zstd
+{% endif %}
+{% if firmware %}
+{% filter indent(6, first=3DTrue) %}
+{% include "blocks/deploy/firmware_image.yml.j2" %}
+{% endfilter %}
+{% endif %}
diff --git a/tests/templates/blocks/header/mcom.yml.j2 b/tests/templates/bl=
ocks/header/mcom.yml.j2
new file mode 100644
index 00000000..757e32ae
--- /dev/null
+++ b/tests/templates/blocks/header/mcom.yml.j2
@@ -0,0 +1,29 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+job_name: {{ ("mtda-mcom-" ~ test_function) | q }}
+device_type: mcom-mtda
+timeouts:
+  job:
+    minutes: 180
+  action:
+    minutes: 95
+  connection:
+    minutes: 25
+priority: medium
+visibility: public
+context:
+  lava_test_results_dir: /home/lava/%s
+notify:
+  criteria:
+    status: finished
+  recipients:
+  - to:
+     method: email
+     email: cip-testing-results@lists.cip-project.org
diff --git a/tests/templates/blocks/header/qemu.yml.j2 b/tests/templates/bl=
ocks/header/qemu.yml.j2
new file mode 100644
index 00000000..5e21118b
--- /dev/null
+++ b/tests/templates/blocks/header/qemu.yml.j2
@@ -0,0 +1,35 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# job_title: "IEC layer testing" | "secure boot testing" | "software updat=
e testing"
+device_type: qemu
+job_name: {{ (architecture ~ " " ~ job_title) | q }}
+timeouts:
+  job:
+    minutes: 50
+  action:
+   minutes: 40
+  actions:
+    power-off:
+      seconds: 60
+priority: medium
+tags:
+- swtpm-jobs
+visibility: public
+notify:
+  criteria:
+    status: finished
+  recipients:
+  - to:
+     method: email
+     email: cip-testing-results@lists.cip-project.org
+context:
+  arch: {{ context_architecture }}
+  guestfs_interface: virtio
+  lava_test_results_dir: '/home/lava-%s'
diff --git a/tests/templates/blocks/test/iec.yml.j2 b/tests/templates/block=
s/test/iec.yml.j2
new file mode 100644
index 00000000..74c04c06
--- /dev/null
+++ b/tests/templates/blocks/test/iec.yml.j2
@@ -0,0 +1,19 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# TEST_BLOCK
+- test:
+     timeout:
+       minutes: {{ IEC_TEST_TIMEOUT_MINUTES }}
+     definitions:
+     - repository: https://gitlab.com/cip-project/cip-testing/cip-security=
-tests.git
+       from: git
+       revision: 88134a939f06c456d4978db9c050f9afc74c5d3b
+       path: iec-security-tests/Singlenode-TestDefinition.yaml
+       name: Security-Testcases
diff --git a/tests/templates/blocks/test/monitor.yml.j2 b/tests/templates/b=
locks/test/monitor.yml.j2
new file mode 100644
index 00000000..69e7fa2d
--- /dev/null
+++ b/tests/templates/blocks/test/monitor.yml.j2
@@ -0,0 +1,17 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- test:
+    monitors:
+    - end: {{ end_monitor | q }}
+      name: corrupted-{{ artifact }}-image
+      pattern: _unused_
+      start: {{ start_monitor | q }}
+    timeout:
+      minutes: 25
diff --git a/tests/templates/blocks/test/swupdate_apply.yml.j2 b/tests/temp=
lates/blocks/test/swupdate_apply.yml.j2
new file mode 100644
index 00000000..65693746
--- /dev/null
+++ b/tests/templates/blocks/test/swupdate_apply.yml.j2
@@ -0,0 +1,26 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# TEST_BLOCK 1
+# Fail the job if software update application failed
+- test:
+    timeout:
+      minutes: 15
+    definitions:
+    - repository:
+        metadata:
+          format: Lava-Test Test Definition 1.0
+          name: sample-test
+          description: "Test software update"
+        run:
+          steps:
+            - swupdate -l 5 -d "-u {{ image_url }}{{ swu_suffix }}.swu" ||=
 lava-test-raise "Fail job"
+      from: inline
+      name: sample-test-1
+      path: inline/sample-test.yaml
diff --git a/tests/templates/blocks/test/swupdate_check_ustate.yml.j2 b/tes=
ts/templates/blocks/test/swupdate_check_ustate.yml.j2
new file mode 100644
index 00000000..5bec0ca2
--- /dev/null
+++ b/tests/templates/blocks/test/swupdate_check_ustate.yml.j2
@@ -0,0 +1,26 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# TEST BLOCK 2
+# Fail the job if ustate is not the expected updatestate after reboot
+- test:
+    timeout:
+      minutes: 5
+    definitions:
+    - repository:
+        metadata:
+          format: Lava-Test Test Definition 1.0
+          name: sample-test
+          description: "check boot loader environment variables"
+        run:
+          steps:
+            - if [ $(bg_printenv | grep ustate | awk 'FNR =3D=3D 2{print $=
2}') =3D {{ updatestate }} ]; then {{ confirm_command }}; else lava-test-ra=
ise "Fail job"; fi
+      from: inline
+      name: sample-test-{{ test_number }}
+      path: inline/sample-test.yaml
diff --git a/tests/templates/blocks/test/swupdate_inline.yml.j2 b/tests/tem=
plates/blocks/test/swupdate_inline.yml.j2
new file mode 100644
index 00000000..0db1eec9
--- /dev/null
+++ b/tests/templates/blocks/test/swupdate_inline.yml.j2
@@ -0,0 +1,30 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# TEST_BLOCK
+# Fail the job if software update application error is not as expected
+# the commands are in steps/<steps>.yml
+# Parameter: inline_name, name of the test definition, unique in the job
+- test:
+    timeout:
+      minutes: 25
+    definitions:
+    - repository:
+        metadata:
+          format: Lava-Test Test Definition 1.0
+          name: sample-test
+          description: "Test software update by modifying the files"
+        run:
+          steps:
+{% filter indent(12, first=3DTrue) %}
+{% include "steps/" ~ steps ~ ".yml.j2" %}
+{% endfilter %}
+      from: inline
+      name: {{ inline_name }}
+      path: inline/sample-test.yaml
diff --git a/tests/templates/blocks/test/swupdate_mcom.yml.j2 b/tests/templ=
ates/blocks/test/swupdate_mcom.yml.j2
new file mode 100644
index 00000000..96f01421
--- /dev/null
+++ b/tests/templates/blocks/test/swupdate_mcom.yml.j2
@@ -0,0 +1,27 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# TEST BLOCK 1
+# Fail the job if software update application failed
+- test:
+    timeout:
+      minutes: 15
+    definitions:
+    - repository:
+        metadata:
+          format: Lava-Test Test Definition 1.0
+          name: sample-test
+          description: "Test software update"
+        run:
+          steps:
+            - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JO=
B_ID/downloads/common/cip-core-image-security-cip-core-{{ distribution }}-{=
{ architecture }}.swu --output test.swu
+            - if swupdate -l 5 -i test.swu; then echo software update is s=
uccessful!!; else lava-test-raise "Fail job"; fi
+      from: inline
+      name: sample-test-1
+      path: inline/sample-test.yaml
diff --git a/tests/templates/jobs.yml b/tests/templates/jobs.yml
new file mode 100644
index 00000000..1373ac34
--- /dev/null
+++ b/tests/templates/jobs.yml
@@ -0,0 +1,202 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# LAVA job definitions, rendered by scripts/lava_jobs.py from jobs/<templa=
te>.yml.j2.
+#
+# Per test:
+#   template:     job template in tests/templates/jobs
+#   output_name:  file name, format string over {test} and {target}
+#   values:       values for the templates (job_title, monitors, steps, ..=
.),
+#                 see doc/README.lava-testing.md; the defaults are in
+#                 `defaults.values` below
+#   per_arch:     {<target>: {values: {...}}}, values that differ for a ta=
rget
+#   also_on_flash: true if the test also runs on the devices that flash th=
e whole
+#                 disk (flash_devices); the job template then has a
+#                 `platform =3D=3D "flash"` branch
+#   targets:      optional. The only targets the test runs on, for a test =
that
+#                 does not run on all of them, e.g. [qemu-amd64]. Without =
it
+#                 the test runs on `defaults.targets`, and on the flash de=
vices
+#                 if `also_on_flash` is true. For every other target the g=
enerator
+#                 writes no job.
+#   swap_ovmf:    use OVMF keys of the other release (mismatch keys test)
+
+# Real devices on which the whole disk is flashed, which tests like swupda=
te and
+# secure boot need. target: device, the device names the blocks in
+# tests/templates/blocks (header/<device>.yml, deploy/<device>.yml, ...).
+flash_devices:
+  x86-uefi: mcom
+
+# Defaults of the keys of a test, replaced by the same key of a test.
+defaults:
+  # The targets a test runs on if it has no `targets` key. They must be QE=
MU
+  # targets of scripts/lava_jobs.py. A test with `also_on_flash: true` run=
s on
+  # the flash_devices as well.
+  targets: [qemu-amd64, qemu-arm64, qemu-arm]
+  # The value of every variable a test can set, and the parameters of the
+  # blocks (set by the job templates with {% with %}), see
+  # doc/README.lava-testing.md. A value in `values` of a test or of `per_a=
rch`
+  # replaces the default.
+  values:
+    updatestate: "2"
+    disk: sda
+    efi_name: bootx64.efi
+    overlay: overlay-1.1.1.4
+    start_message: "kernel: C:BOOT1:linux.efi"
+    confirm_command: bg_setenv -c
+    reboot_without_confirm: false
+    swu_suffix: ""
+    second_boot: false
+    secure_boot: false
+    # Parameters of blocks, set by the job templates with {% with %}:
+    boot_timeout: 25       # minutes, blocks/boot/qemu.yml.j2
+    boot_message: null     # expected kernel start message, blocks/boot/qe=
mu.yml.j2
+    downloaded: false      # deploy the image downloaded before, blocks/de=
ploy/tmpfs.yml.j2
+    test_number: 2         # number in the name of the test, swupdate_chec=
k_ustate.yml
+    inline_name: sample-test-1  # name of the test, blocks/test/swupdate_i=
nline.yml.j2
+
+tests:
+  IEC:
+    template: iec
+    output_name: "{test}_{target}.yml"
+    values:
+      job_title: IEC layer testing
+    also_on_flash: true
+
+  secure-boot:
+    template: secure_boot
+    output_name: "{test}_{target}.yml"
+    values:
+      job_title: secure boot testing
+    also_on_flash: true
+
+  swupdate:
+    template: swupdate
+    output_name: "{test}_{target}.yml"
+    values:
+      job_title: software update testing
+    also_on_flash: true
+    per_arch:
+      x86-uefi:
+        values:
+          overlay: overlay-2.1.1.4
+
+  kernel-panic:
+    template: swupdate
+    output_name: "{test}_{target}.yml"
+    values:
+      job_title: kernel-panic_rollback_testing
+      updatestate: 3
+      start_message: "Kernel panic - not syncing: sysrq triggered crash"
+      swu_suffix: -broken
+
+  initramfs-crash:
+    template: swupdate
+    output_name: "{test}.yml"
+    # the partition layout of corrupt_partition is only checked on qemu-am=
d64
+    targets: [qemu-amd64]
+    values:
+      job_title: initramfs-crash_rollback_testing
+      updatestate: 3
+      start_message: "Can't open verity rootfs - continuing will lead to a=
 broken trust chain!"
+      steps: corrupt_partition
+
+  swupdate-reboot-without-confirm:
+    template: swupdate
+    output_name: "{test}_reboot_without_confirm_{target}.yml"
+    values:
+      job_title: software update testing
+      reboot_without_confirm: true
+      confirm_command: echo No update confirm
+
+  secure-boot-unsigned-kernel:
+    template: secure_boot_negative
+    output_name: "{test}_unsigned_kernel_{target}.yml"
+    values:
+      job_title: secure boot testing
+      steps: unsigned_kernel
+      artifact: linux
+      start_monitor: Cannot load specified kernel image
+      end_monitor: Access Denied
+    per_arch:
+      qemu-arm64:
+        values:
+          disk: vda
+          start_monitor: Image not authenticated
+          end_monitor: Application failed
+      qemu-arm:
+        values:
+          disk: vda
+          start_monitor: Image not authenticated
+          end_monitor: Application failed
+
+  secure-boot-unsigned-bootloader:
+    template: secure_boot_negative
+    output_name: "{test}_unsigned_bootloader_{target}.yml"
+    values:
+      job_title: secure boot testing
+      steps: unsigned_bootloader
+      artifact: bootloader
+      start_monitor: Access Denied
+      end_monitor: "BdsDxe: failed to load Boot"
+    per_arch:
+      qemu-arm64:
+        values:
+          disk: vda
+          efi_name: bootaa64.efi
+          start_monitor: Image not authenticated
+          end_monitor: EFI Boot failed!
+      qemu-arm:
+        values:
+          disk: vda
+          efi_name: bootarm.efi
+          start_monitor: Image not authenticated
+          end_monitor: EFI Boot failed!
+
+  secure-boot-corrupt-rootfs:
+    template: secure_boot_negative
+    output_name: "{test}_corrupt_rootfs_{target}.yml"
+    values:
+      job_title: secure boot testing
+      steps: corrupt_rootfs
+      artifact: rootfs
+      start_monitor: "EFI stub: UEFI Secure Boot is enabled."
+      end_monitor: "reboot: Restarting system with command 'dm-verity devi=
ce corrupted'"
+
+  secure-boot-mismatch-keys:
+    template: secure_boot_negative
+    output_name: "{test}_mismatch_keys_{target}.yml"
+    targets: [qemu-amd64]
+    swap_ovmf: true
+    values:
+      job_title: secure boot testing
+      steps: no_postprocess
+      artifact: keys
+      start_monitor: Access Denied
+      end_monitor: "BdsDxe: failed to load Boot"
+
+  swupdate-corrupt-swu:
+    template: swupdate_negative
+    output_name: "{test}_corrupt_swu_{target}.yml"
+    values:
+      job_title: software update testing
+      steps: corrupt_swu
+
+  swupdate-corrupt-swu-artifact:
+    template: swupdate_negative
+    output_name: "{test}_corrupt_swu_artifact_{target}.yml"
+    values:
+      job_title: software update testing
+      steps: corrupt_swu_artifact
+
+  swupdate-apply-same-image-swu:
+    template: swupdate_negative
+    output_name: "{test}_same_uuid_{target}.yml"
+    values:
+      job_title: software update testing
+      steps: same_uuid
diff --git a/tests/templates/jobs/iec.yml.j2 b/tests/templates/jobs/iec.yml=
.j2
new file mode 100644
index 00000000..acbc6bf4
--- /dev/null
+++ b/tests/templates/jobs/iec.yml.j2
@@ -0,0 +1,22 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Job template of the IEC layer test, QEMU and the flash devices.
+
+{% include "blocks/header/" ~ device ~ ".yml.j2" %}
+actions:
+{% if platform =3D=3D "flash" %}
+{% include "blocks/deploy/" ~ device ~ ".yml.j2" %}
+{% include "blocks/boot/" ~ device ~ ".yml.j2" %}
+{% else %}
+{% include "blocks/command/start_tpm.yml.j2" %}
+{% include "blocks/deploy/tmpfs.yml.j2" %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% endif %}
+{% include "blocks/test/iec.yml.j2" %}
diff --git a/tests/templates/jobs/secure_boot.yml.j2 b/tests/templates/jobs=
/secure_boot.yml.j2
new file mode 100644
index 00000000..af25c053
--- /dev/null
+++ b/tests/templates/jobs/secure_boot.yml.j2
@@ -0,0 +1,25 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Job template of the secure boot test, QEMU and the flash devices.
+
+{% include "blocks/header/" ~ device ~ ".yml.j2" %}
+actions:
+{% if platform =3D=3D "flash" %}
+{% include "blocks/deploy/" ~ device ~ ".yml.j2" %}
+{% with secure_boot=3Dtrue %}
+{% include "blocks/boot/" ~ device ~ ".yml.j2" %}
+{% endwith %}
+{% else %}
+{% include "blocks/command/start_tpm.yml.j2" %}
+{% include "blocks/deploy/tmpfs.yml.j2" %}
+{% with boot_message=3D"EFI stub: UEFI Secure Boot is enabled." %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% endwith %}
+{% endif %}
diff --git a/tests/templates/jobs/secure_boot_negative.yml.j2 b/tests/templ=
ates/jobs/secure_boot_negative.yml.j2
new file mode 100644
index 00000000..e85ef58b
--- /dev/null
+++ b/tests/templates/jobs/secure_boot_negative.yml.j2
@@ -0,0 +1,22 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Job template of the negative secure boot tests. The image is modified by
+# the docker postprocess of the downloads deploy; the `steps` variable nam=
es
+# the file in steps/ with its commands.
+
+{% include "blocks/header/qemu.yml.j2" %}
+actions:
+{% include "blocks/command/start_tpm.yml.j2" %}
+{% include "blocks/deploy/downloads_postprocess.yml.j2" %}
+{% with downloaded=3Dtrue %}
+{% include "blocks/deploy/tmpfs.yml.j2" %}
+{% endwith %}
+{% include "blocks/boot/qemu_noprompt.yml.j2" %}
+{% include "blocks/test/monitor.yml.j2" %}
diff --git a/tests/templates/jobs/swupdate.yml.j2 b/tests/templates/jobs/sw=
update.yml.j2
new file mode 100644
index 00000000..4e0d18f5
--- /dev/null
+++ b/tests/templates/jobs/swupdate.yml.j2
@@ -0,0 +1,50 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Job template of the software update tests (swupdate, kernel-panic,
+# initramfs-crash, swupdate-reboot-without-confirm), QEMU and the flash de=
vices.
+
+{% include "blocks/header/" ~ device ~ ".yml.j2" %}
+actions:
+{% if platform =3D=3D "flash" %}
+{% include "blocks/deploy/" ~ device ~ "_swu.yml.j2" %}
+{% include "blocks/deploy/" ~ device ~ ".yml.j2" %}
+{% include "blocks/boot/" ~ device ~ ".yml.j2" %}
+{% include "blocks/test/swupdate_" ~ device ~ ".yml.j2" %}
+{% with second_boot=3Dtrue %}
+{% include "blocks/boot/" ~ device ~ ".yml.j2" %}
+{% endwith %}
+{% include "blocks/test/swupdate_check_ustate.yml.j2" %}
+{% else %}
+{% include "blocks/command/start_tpm.yml.j2" %}
+{% include "blocks/deploy/tmpfs.yml.j2" %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% include "blocks/test/swupdate_apply.yml.j2" %}
+{% if steps is defined %}
+<# swupdate_apply is sample-test-1 already #>
+{% with inline_name=3D"sample-test-" ~ steps %}
+{% include "blocks/test/swupdate_inline.yml.j2" %}
+{% endwith %}
+{% endif %}
+{% include "blocks/command/restart_tpm.yml.j2" %}
+{% with boot_timeout=3D5, boot_message=3Dstart_message %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% endwith %}
+{% include "blocks/test/swupdate_check_ustate.yml.j2" %}
+{% if reboot_without_confirm %}
+{% include "blocks/command/restart_tpm.yml.j2" %}
+{% with boot_timeout=3D5, boot_message=3D"kernel: C:BOOT0:linux.efi" %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% endwith %}
+# Fail the job if ustate is not 3 (failed) after reboot
+{% with updatestate=3D"3", confirm_command=3D"echo ustate status failed", =
test_number=3D3 %}
+{% include "blocks/test/swupdate_check_ustate.yml.j2" %}
+{% endwith %}
+{% endif %}
+{% endif %}
diff --git a/tests/templates/jobs/swupdate_negative.yml.j2 b/tests/template=
s/jobs/swupdate_negative.yml.j2
new file mode 100644
index 00000000..ecb18436
--- /dev/null
+++ b/tests/templates/jobs/swupdate_negative.yml.j2
@@ -0,0 +1,19 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Job template of the negative software update tests. The `steps` variable
+# names the file in steps/ with the shell commands of the test.
+
+{% include "blocks/header/qemu.yml.j2" %}
+actions:
+{% include "blocks/command/start_tpm.yml.j2" %}
+{% include "blocks/deploy/swu.yml.j2" %}
+{% include "blocks/deploy/tmpfs.yml.j2" %}
+{% include "blocks/boot/qemu.yml.j2" %}
+{% include "blocks/test/swupdate_inline.yml.j2" %}
diff --git a/tests/templates/steps/corrupt_partition.yml.j2 b/tests/templat=
es/steps/corrupt_partition.yml.j2
new file mode 100644
index 00000000..62fedffd
--- /dev/null
+++ b/tests/templates/steps/corrupt_partition.yml.j2
@@ -0,0 +1,11 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Corrupt the rootfs partition after the update, the initramfs must not bo=
ot it.
+- dd if=3D/dev/urandom of=3D/dev/{{ disk }}5 bs=3D512 count=3D1
diff --git a/tests/templates/steps/corrupt_rootfs.yml.j2 b/tests/templates/=
steps/corrupt_rootfs.yml.j2
new file mode 100644
index 00000000..a4dd6f2e
--- /dev/null
+++ b/tests/templates/steps/corrupt_rootfs.yml.j2
@@ -0,0 +1,16 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- "apt-get update"
+- "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y fdisk"
+- "rootfs_start_sector=3D$(fdisk -l -o Name,Start cip-core-image-security-=
cip-core-{{ distribution }}-{{ architecture }}.wic | awk -v name=3Dsystema =
'$0 ~ name {print $2}')"
+- "rootfs_start=3D$((${rootfs_start_sector} * 512))"
+# The value 96 is squashfs superblock header size, so skip header and corr=
upt the data after that.
+- "offset=3D$((${rootfs_start} + 96))"
+- "dd if=3D/dev/zero of=3Dcip-core-image-security-cip-core-{{ distribution=
 }}-{{ architecture }}.wic bs=3D1 seek=3D${offset} count=3D8 conv=3Dnotrunc=
"
diff --git a/tests/templates/steps/corrupt_swu.yml.j2 b/tests/templates/ste=
ps/corrupt_swu.yml.j2
new file mode 100644
index 00000000..64b4ebf6
--- /dev/null
+++ b/tests/templates/steps/corrupt_swu.yml.j2
@@ -0,0 +1,15 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloa=
ds/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architectu=
re }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }=
}-{{ architecture }}.swu
+- mkdir -p swu
+- dd if=3D/dev/zero of=3D/root/cip-core-image-security-cip-core-{{ distrib=
ution }}-{{ architecture }}.swu bs=3D1M count=3D5
+- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
+- cat /root/swupdate.txt
+- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt;=
 then lava-test-case corrupt-swu-rejected --result pass; else lava-test-cas=
e corrupt-swu-rejected --result fail; fi
diff --git a/tests/templates/steps/corrupt_swu_artifact.yml.j2 b/tests/temp=
lates/steps/corrupt_swu_artifact.yml.j2
new file mode 100644
index 00000000..62dfc271
--- /dev/null
+++ b/tests/templates/steps/corrupt_swu_artifact.yml.j2
@@ -0,0 +1,18 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloa=
ds/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architectu=
re }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }=
}-{{ architecture }}.swu
+- mkdir -p swu
+- cpio -ivd --directory=3D/root/swu < /root/cip-core-image-security-cip-co=
re-{{ distribution }}-{{ architecture }}.swu
+- dd if=3D/dev/zero of=3D/root/swu/cip-core-image-security-cip-core-{{ dis=
tribution }}-{{ architecture }}.delta_update bs=3D1 count=3D256
+- cd /root/swu
+- for file in sw-description sw-description.sig cip-core-image-security-ci=
p-core-{{ distribution }}-{{ architecture }}.delta_update; do echo "${file}=
"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-cor=
e-{{ distribution }}-{{ architecture }}.swu
+- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ =
architecture }}.swu > /root/swupdate.txt 2>&1 || true
+- cat /root/swupdate.txt
+- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-te=
st-case corrupt-swu-artifact-rejected --result pass; else lava-test-case co=
rrupt-swu-artifact-rejected --result fail; fi
diff --git a/tests/templates/steps/no_postprocess.yml.j2 b/tests/templates/=
steps/no_postprocess.yml.j2
new file mode 100644
index 00000000..61f20ebc
--- /dev/null
+++ b/tests/templates/steps/no_postprocess.yml.j2
@@ -0,0 +1,10 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- "echo 'no postprocess steps'"
diff --git a/tests/templates/steps/same_uuid.yml.j2 b/tests/templates/steps=
/same_uuid.yml.j2
new file mode 100644
index 00000000..aef64ca2
--- /dev/null
+++ b/tests/templates/steps/same_uuid.yml.j2
@@ -0,0 +1,18 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloa=
ds/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architectu=
re }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }=
}-{{ architecture }}.swu
+- mkdir -p swu
+- cpio -ivd --directory=3D/root/swu < /root/cip-core-image-security-cip-co=
re-{{ distribution }}-{{ architecture }}.swu
+- current_uuid=3D$( cat /etc/os-release | grep IMAGE_UUID=3D | cut -d'"' -=
f 2)
+- swu_uuid=3D$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=3D=
' -f3 | cut -c 1-36)
+- sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
+- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution =
}}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
+- cat /root/swupdate.txt
+- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-te=
st-case same-uuid-update-rejected --result pass; else lava-test-case same-u=
uid-update-rejected --result fail; fi
diff --git a/tests/templates/steps/unsigned_bootloader.yml.j2 b/tests/templ=
ates/steps/unsigned_bootloader.yml.j2
new file mode 100644
index 00000000..ec9c5380
--- /dev/null
+++ b/tests/templates/steps/unsigned_bootloader.yml.j2
@@ -0,0 +1,16 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- "apt-get update"
+- "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish sbsigntoo=
l"
+- "guestfish add cip-core-image-security-cip-core-{{ distribution }}-{{ ar=
chitecture }}.wic : run : mount /dev/{{ disk }}1 / : copy-out /EFI/BOOT/{{ =
efi_name }} ."
+- "sbverify --list {{ efi_name }}"
+- "sbattach --remove {{ efi_name }}"
+- "sbverify --list {{ efi_name }}"
+- "guestfish add cip-core-image-security-cip-core-{{ distribution }}-{{ ar=
chitecture }}.wic : run : mount /dev/{{ disk }}1 / : copy-in {{ efi_name }}=
 /EFI/BOOT/"
diff --git a/tests/templates/steps/unsigned_kernel.yml.j2 b/tests/templates=
/steps/unsigned_kernel.yml.j2
new file mode 100644
index 00000000..7a2730da
--- /dev/null
+++ b/tests/templates/steps/unsigned_kernel.yml.j2
@@ -0,0 +1,16 @@
+#
+# Copyright (c) Siemens AG, 2026
+#
+# Authors:
+#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
+#
+# SPDX-License-Identifier: MIT
+#
+
+- "apt-get update"
+- "DEBIAN_FRONTEND=3Dnoninteractive apt-get install -y guestfish sbsigntoo=
l"
+- "guestfish add cip-core-image-security-cip-core-{{ distribution }}-{{ ar=
chitecture }}.wic : run : mount /dev/{{ disk }}2 / : copy-out /linux.efi ."
+- "sbverify --list linux.efi"
+- "sbattach --remove linux.efi"
+- "sbverify --list linux.efi"
+- "guestfish add cip-core-image-security-cip-core-{{ distribution }}-{{ ar=
chitecture }}.wic : run : mount /dev/{{ disk }}2 / : copy-in linux.efi /"
--=20
2.56.1

