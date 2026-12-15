Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.61])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.104224.1797352326611975776
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 08:32:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=oh8GYdKT;
 spf=pass (domain: siemens.com, ip: 52.101.65.61, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6T2HV6Ibl/23zHEfb3YSHqedjjDGXJ7OiQTrpItbLyqKX1/0TL0VkMzseRVkSljTwtZHLATh4lJjnvFEiRz6BTFecABHX4hwGibq7xveW9RAERTbR+luFwuSRbvPqkeP3bxR7pG9WU/AzD1yWo25me3rgIlFg6aDXjQ0UqrifNeP1sAsldxyFumTGAqnYJAQ9gkCDD0gMoAVH2f2zezL4AU/FyvbJor6wcZ5THthmo5/szIDiAqzJ5AQPEhPRIXF8L7fI8304liY2Swgtcm4q3j+PUkOi+r0PHkzJTK4QMsC31+s83di6EyzqRiy3q9yVY62yguidofxRddrI+dxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DqHQqquj4DvEvoj4Zt2tvzyvb6Fa/C15jbPxg9FQVrE=;
 b=YdC8YGXYQ1DZ1XgrHfKFlnlNn/5ARgAKgPDbVFAiPh4rF/k9S2RpH69WTWtjf1d1H06mz+TCs+05NSPABytF5koYEcuuBPNeZkxewXxaUiZ7lBG/lVt5QogK4uMK/aa5MfmIoVBd3ehqcKTe5/AewECH0jsNASl18XAOhvDKuSvOBFW2OuQsRfr9pcQlaU2Xw0V0IFceI84MctbtnRA3mu24T3KyAgFwl8nLUFikta/thRa4qsaBuzxqQ2+BqOGXsDXKgyZAwdZwhQdkeGCdgIj4Zw7Y+gyUn9CS4pmof3qc7pXxkA3Lk1CfWmVAp37DGHMkX67tuhZ+FOxCMeBhmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DqHQqquj4DvEvoj4Zt2tvzyvb6Fa/C15jbPxg9FQVrE=;
 b=oh8GYdKTmJi7uQpUbGvbZ0YYROMx/NnK8MjBgIIsNK1yY22Mty6Wx5opEdfo/TyNPRyu4AiGMY1ZeVwNoRfMqr5uPdBtJHZEbpPi97x6AVs/lLGwc3/58S2u/vtchG/wBgKrXE+XcEJ/DctOmlVhYEqCQr7yWuOLsnIQRaSFZEwpERN7tvtPk0cnLMWNJj0MCQqiF7NlToiWjjtYPvk+NNB4C8EWEdVWTFcNXD/ndlMKa8MI5/d09FbauR4QQvilJbJqaJPgrrovABgypJ4I09+p+zJDbjLkcBIVPV/Mp4b0cUsBqYlPj0ElV/viRQnLHXuNEVFOXj4FS+T+yiOEzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8703.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 16:32:01 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 16:32:01 +0000
Message-ID: <1c2f83a9-b3e8-483f-86a6-8dfd76490173@siemens.com>
Date: Tue, 15 Dec 2026 17:31:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 7/9] scripts: add a Python LAVA
 job generator with Jinja2 templates
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
 <20261214141246.1443907-8-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214141246.1443907-8-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0219.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::24) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8703:EE_
X-MS-PublicTrafficType: Email
client-request-id: da5fa6f6-46e7-457e-a777-52f41b5dd693
request-id: 29e9ea77-2cff-44e4-7849-08df5ac8f218
X-MS-Office365-Filtering-Correlation-Id: 29e9ea77-2cff-44e4-7849-08df5ac8f218
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261022105027099003|261021135927099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: fdd6zzVbt9pvON2HN2pddQ8Zz7qAcmfilpmhDsLsBf+EfaAJnQjMm1BSrOh+fnjwZUK0wzU3ZQEiuqVjVvnMV3Lf+eT2JNU0Xuu4+PpqG9g3LNkYM982iWWXjB29FJ8h4PIumXOhoaD1pzTPZWbwoQpJj51FVhH2KT7QfvEQEhM2A+vFTJoj8ibU5+34p6D6ejFyT5hj7brAJO5kKB+PwsyUyXuK10QfcbtcEsppBAfCk4EnkTbKviEq3DH8HEzVDNpRTUn0V2USs+rYHYi56DsVGFGGZDnzzaiKA5+k4Hz4kcpMrJtXBejBfnLVVOeD+oPNSLjC/BfHlKROR+PZK6JwPHvOWpPtvzveKVleY6AwLPmfDW3hRkWeJkRINv4Oit638+itHMCLCBdnbYANWP9DWpCwZkl0uuH06JQn/LN+61tlLBaw4GVr9o5vzMA7WHmWfSfKEpAswW3sWpYNrzKCyp4s44czHdl7Sb2GTpU6R/IWUwPx1qcXg01dlR+tSCvOxwTzy5JKF2iworcQzFGoyYSE1E5k/EXceggC1vyfmsTFFvz98m0Aon+35MXAU6RB4RYj5qiaqG/7Lo/Pd4AJkHnRF1g/p/xct5hvLL5z7Zuu4opWM0QhfCKt0KCDhx2GQ4Eb5wDvvtJLBON1JGFXm+ovpPSm4YzUcwCYP34=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHZZVEZaUjRJTVRFdkQ3WkJOZU16UkVRQXBXd2xLd3FBcGFzTFhERTVqTm9U?=
 =?utf-8?B?SkZTRVNYMnpCcVYzeXJCVUxGTHJLemJtdVRsNTlUa0JpRys0WjZRMmxBbDRu?=
 =?utf-8?B?QzJia25pSW53YW5jaDlYcHoxcWhLTFpWT0dRWWhlRXZxZzh5UlJla1Jmb3FX?=
 =?utf-8?B?ZVBUK2Zmby91QkovQWlqcHhaUTRib25CRDdBVkF5aFRmaXdhU1U3VXNJajdC?=
 =?utf-8?B?UGFRd1BvMDM3VzQ5M09Vbjl5ZmQzQlI2VmVLc2VUSkRwVERZanowYitWZTgv?=
 =?utf-8?B?dHUzcDFicUZBR1FibXN2NTVqSEdaNEpQb2hhQXBMVDZFUmpiZzhPcFp4M2Yr?=
 =?utf-8?B?Z29oL3JpU3l0bjFEcjZMSm16RUgvbnZvZFVMdkV2M1N0bk5YcWxHcy9WZWVO?=
 =?utf-8?B?VDFVSmU4MUppUXZlUDNFUWp0b0tnK2hGVUJtNWgzR3JXK3NvYUJTR1FIYk5a?=
 =?utf-8?B?M0hIOEpudkEzMkI3dEpscXpJb1NsQUMrSElDUXZIc3ZtS1V2WGNlSzBQWjgy?=
 =?utf-8?B?eG96b3pBU2lqMWlsbkpkRWVSWnd0VmJ5MGZ6M0ZhQVhub0RQbGNRSm8xODI3?=
 =?utf-8?B?bGlDcVR6YmJ6V3lyYW42UU1pSElsRXBuUVJRSFQ2L3JEUCtsS3lUZmFWRVFy?=
 =?utf-8?B?cTlhTnc4ZVpXckNJZkpKOTFnTnBDTDZZRjc0RzhidzUydlFKYTFwYVJlakU2?=
 =?utf-8?B?clFKaDNQN0dNNEI4VUc3TmRPREZmcGdWVkhMakx1T1VMSFlUUkdrYmtPbTFI?=
 =?utf-8?B?QXVpUStXVGRDQnJLWEFqaVBabmdGSUNwaWRXdUlNOTRDV0JLMXI1TjhNYjdZ?=
 =?utf-8?B?UThrNWV5bGRlY0V1a1kyVC8rSVYvS2FrQ1ZZQXhJVTVqKzdqb2xZU0lvaGIx?=
 =?utf-8?B?RFdPWWdSSGltd0EyKzkwcU0xclVBMzl6ZWc0SE81M1VGdGd1MGxHcktsZ0dF?=
 =?utf-8?B?YjBldzRKZ2o2VXBMY1RZTGNhVlZXODVscXV3WFRXUlpBbTZ5QXF2dWExa2NO?=
 =?utf-8?B?dnhNMm1xTldKQ3pWZlpWSFJleGNQZTdPSWxWR093eUh3SkdvSkF0MDIvenZz?=
 =?utf-8?B?YTVTeDh6Z0N5REtYKzRkNnV5citWWXRDYUFNbFVZVVJzSFArTGI4VmR3bHQ4?=
 =?utf-8?B?VTNEQ0t6aWduWXNvWFJvZGI1NEppNVljdjIyVHJEcC9KanNlQlVoSXIvZElh?=
 =?utf-8?B?R2tnTXNRT3ZTSnhpR2lmemlBWnFaaUh5UlNDV2dYbWJvQUpqQnRNUzBFOFlR?=
 =?utf-8?B?OUhCVmFJdjRzZ1dRS3JwMkIvNWk1aitOc1BXQ2swUWNFazNVdUV5T0tOOFFE?=
 =?utf-8?B?REp6ODVXaStNazdmSDIxaXRUbVRoSnc0Uk1aWFpjL3Bpdi9IS1lvS2hVTytr?=
 =?utf-8?B?andVZWtqWnVaZUNDdGNpVk54eU5LV0lYNzZ3dmgzZUtqVzFPNGhjN0tkdVdh?=
 =?utf-8?B?OGkwek95VytTTFpDRXB1Rzd6akJITkw0SkdIYmJtSk9ocXV6c1oyOVhrYXVO?=
 =?utf-8?B?dEs0K0h1WDdkS3dwQlkxaFI2V2lNb1kxVlhzV25LOXBTNUlDV2lEb2YyVHBr?=
 =?utf-8?B?M0NwMHA5QWNBeEZ2dG9vd21pU1RIWXNncndxYUo3b2tUYUZjd2FKSHEwKzBo?=
 =?utf-8?B?T1lMZW9NbVA4WjlaQzY4NkhSMzBxRnJ3SVVkMjBHVDUzdGNsNWdFQUhleTUy?=
 =?utf-8?B?eDNmMHlTMWV5dUV1dzlUVC9kRy9LNFM0Z0VIMlZ5OGU1Z0pBS01SQmxkdlpo?=
 =?utf-8?B?b3doK2svMWxSRjV3QkMrYnUzcy9DT3pBc2xSY2ZNUVYvMnk5c3NkSHEwR09z?=
 =?utf-8?B?WDlUZkZRaysydGNLVC93NFk4OXdUdzFQMy9Sek5vaU9KcGh4alY3alhTYlBu?=
 =?utf-8?B?SURrayswYmMzNXU2blhTbitkVTE2UG91bDVGYmJCcCt0dUdXL01CVDJ4eHdu?=
 =?utf-8?B?MzFiQmhSdUR0QUFiTmY1bkhncHh2QUtMZzVGcTJYNHNzZmFRa21iWEpPb3Bo?=
 =?utf-8?B?U0w5ckVEQ2pzdkd6cE1tQXdrU3RDMXhVSHJsd1BPRURrc3pDb1h1S2ZXbExv?=
 =?utf-8?B?R1dJaURpdXJOVE5zT2pUVm9GN1VDd1VqTWdBZFNNWG5PSDNjcVZvb3ROQWRm?=
 =?utf-8?B?UjloODliaVJVRDZUeGNkYTF1cXlFYWlMUkdSYmFzM29ES0IxeXBlZ2QyQ3l5?=
 =?utf-8?B?WisvaDljeEd2RXhEc0lxSnQ5OWFORjJ6MWVISk02c245aHc5dUJxYXM2QkJX?=
 =?utf-8?B?QWVoMHdxOHZ5bVhITXBPa20yZ0YrcXhLVHJtcG8rY2MrUFFjWHd0OVAreUF2?=
 =?utf-8?B?U0dLd09sTjN0ZW02RkZwdnhORGdMRk9Kb20rek0wTThucDJ0UUlCZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29e9ea77-2cff-44e4-7849-08df5ac8f218
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:32:01.2309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7sCtjf0i0CxxHSfnurAja6M0CK+UTPSoZmfMhx07L+Rtz86RX0jlQuP6b8EURuaouuHA+BXCee4HEI+jX6Zgkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8703
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 16:32:16 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25414

On 14.12.26 15:12, Quirin Gylstorff wrote:
> submit_lava.sh builds the LAVA jobs by copying YAML templates and
> rewriting them with sed, grep -A <n> and envsubst. A change to a
> template can silently break the line-count based slicing, and the
> result is only checked by the LAVA server.
> 
> Add scripts/lava_jobs.py. It renders one Jinja2 template per kind of
> job (tests/templates/jobs), which includes the blocks of the LAVA
> actions (tests/templates/blocks) and the shell commands of the negative
> tests (tests/templates/steps). tests/templates/jobs.yml lists the
> tests, the QEMU targets and the flash devices, and the values that
> differ per test and per target. The generator rejects unsafe command
> line arguments and values that would change the meaning of the YAML,
> and parses the result before it writes it. For a test that does not
> run on the target, it writes nothing and exits with code 3.
> 
> The mismatch keys test boots with the OVMF keys of trixie, or of
> bookworm on trixie, as the old script did, so it works for every
> release that CIP Core supports. initramfs-crash only runs on
> qemu-amd64, as in CI, because the partition it corrupts is only known
> there. The file name of the kernel-panic job now contains the target.
> 
> The generator is not used yet. A new CI job runs its unit tests and
> flake8.

...but it gains a self-test job in the pipeline, no? This is not
described above. What does it do? Why should it run as part of the main
pipeline? Some words would be good.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
