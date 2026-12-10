Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25726.1796922141541456179
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:02:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=OWhk8vlK;
 spf=pass (domain: siemens.com, ip: 52.101.84.13, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4OKKXUhTq9ibFb4gGBUiv67NLC5q4oCCsYbPgB55u5Q/goy9cokCOBkGC6XaKDVgJ0wGixA/FQ+nJkih1lGnurmmJVmlCTokgWVxLjYszRwRw6gsW49BfY4dFq5gsaZiGCwZxAMR48qqopeGqGw0NfXIjsQHhvDmbwuvOsrkMjZnAPEFkEONAqI+h6/8UeXJsqpM3EsBqWnKkAxr/IzSkJqIN/ZTEgYQPC02zjQsXTgJ2PHL43gjb/Y8ycoL3jPd6ptZj61ehbmA2yLFqseP90B0ecqRW28H7ZMkQy7wVtA0aBsgyBzxSQ+TYWOhe1Wu/ldQhRza3bOb+Y2A7fjRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cFcW6f08ABa+0UFG05eyOd8QFXdtdSllNstTBMjZmwc=;
 b=Ox0cKO7qSGeE6/t1cXpXniYCuptzY0nVukBFfLkGgZFAO0Ugra66bOjwP1QzdijDLX2g83VKfNRJlZw5iGfbpWLP3ahc/WBN+mJOIxbRo6U8DK2p42MmbvbeCwlEHOEtQl1aSamx+2ab3AF+n4fKdrdNBF8P2PXKmNZdf+/ja69gB44FI2/p0D3i/gVREtJAxP2xupxB2syZu2Zdx5s5CbRoxHr16GzvP0WocgZH3O0spSj35i0lXVUSY9lv9A7Oqxq9NomKIph0ymMf4QonaX2NqFH3+rC3bYDMnjv/bZcIkDPGkpMrbmkxoB4aindu4Nc8XBoED9Hvv9M7Sm3vrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cFcW6f08ABa+0UFG05eyOd8QFXdtdSllNstTBMjZmwc=;
 b=OWhk8vlK5KO2UdlYO9Sj5fmGxDfssRbILwTECKhdFHGbqydmDENpTbcprqTOQtGy4XCoHLRX/Etx/KcymIfGc3j/mDgeJ6hLP4xwxAxoatrS07qh+tkzMuXaIu88RKOBhKlExrML0JV/GkC682uw+01rTandFyoY8+4VgTNz3/U8FKrcyLQ5r/xs5o/G9Mp25nPRguwvM3D34hIpkQmAJZ+PLKhn3k7cY6HVQ9KEjfiuTFdmqBOxOXAUIi1SnlsuwiAtvNfS+ijXMkSJFb3o02QEr+WYN76g6g+qr0GWgHis+gaH9oyyocoIicicrTdieaPNM5lEK/DTcTj3UuVBmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB9PR10MB5809.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 17:02:17 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:02:16 +0000
Message-ID: <da9b5751-404a-4741-8caa-fc9749615a93@siemens.com>
Date: Thu, 10 Dec 2026 18:02:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 16/21] ci: Add dracut build
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org, Chris Paterson <Chris.Paterson2@renesas.com>
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-17-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-17-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: IA1P220CA0041.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:462::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB9PR10MB5809:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9140c512-8bb6-431a-8aa3-50e970524f9f
request-id: 895c6da1-0d8a-4ddd-3d24-08df56df580a
X-MS-Office365-Filtering-Correlation-Id: 895c6da1-0d8a-4ddd-3d24-08df56df580a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|55112099003|261021123027099003|261009220027099003|56012099006|261021135927099003|261026121527099003|261102123227099003|261009221227099003|261009221727099003|261022075727099003|261009223027099003|261022115727099003|261009223327099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: P06IEe+ashP93EI31KLd8n9xsyRvdAVvgC2cnjeEMqtmRbl2SkMdW3S7ER01JCJTUIA3FszW5RiFBxitWcu8tRih5dMzX96eNrDFSl48CUzXC7ix3Uh6ShfZRArjqONWPFebnY4gMoP8hW+Ovoi+Er6KOZTSa9P0OXN05BKfG80I8dedlkE+ebD9zzAPqXMUKE3Sg9DkxPciFBFmVrBr33NJtPbYeHpxTLU9LwcbX47eDeuanX3YsOaRNFIvANfGLWNS1YHKXTve7MeUPdh40onYJtF8oiRinE2L7NEd10ZvYkE8DVkey1H9SP/t6aPJXj0Cx77fi7qBrP5niFQ846ZxkhmF0yc8dkoiIysrTs48F6QBhHnzxQzQcKDru92oYskIYD5QNQFDrfhzRbyAN61u4Y/xKf9a4v3K2SJkEqrRRH+I6dwkjDidXUr5ThdlLDHQ8WeVkNyazG8WZmcZAR/60OqyKbGSSOLz9RgqJBCz41EvAyTTx2Cwq0Gcsy9sVmgfzY7QtYTFjQmrCZyGaWHqobhXbCfOpZxA+rmV0W68OoNzxpFtwLG5a7DLXnuSkVZuW2B2MvHWi/11fA9D5Cs2ps0HF1RMHlKZy7u0xBrHj22gSkVQrRXWIXg8ZVzF5GZOGip4EsWedcu652aRswzDJizM/PXYRsMHeHiDNvk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(55112099003)(261021123027099003)(261009220027099003)(56012099006)(261021135927099003)(261026121527099003)(261102123227099003)(261009221227099003)(261009221727099003)(261022075727099003)(261009223027099003)(261022115727099003)(261009223327099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zy9aU1RpWTdtd1hIMkU5aWkwZnN6ZVdqKzVDaks1YjVXNGhSYzJhSzhhL2l5?=
 =?utf-8?B?TXd4c2RxWm90d1c4a1RWZTRkNDJ6c2hySjRvUi9wZUxzSkpJTDNSU2VETVh2?=
 =?utf-8?B?U0dBWUg2azFvRlBGWldnYUtGcE5rK0lOclhZbmFlMHNwODV0akJOS0ptTloy?=
 =?utf-8?B?ODByUHVnWmRwYU5la29oemdqT0tHTk1FdGZqdkcwSHNiS0VTQ2tQUmVWRUlU?=
 =?utf-8?B?UzJmM1N0aisxT1hTOEZLb3JzeXcxUWlsQ0V2U2dBb1JkcHFWNWdUYmRWRXFK?=
 =?utf-8?B?c1ppYW9mejRUU0ZtVWZCK2tyeFJqVXB2UkdCcGYzakJmcERZbkVrdGFKL2NI?=
 =?utf-8?B?Nlk0S0xFU1o4UGRLZ21HaVVsaUUrek9hSGNpZllMZXc0VnB0QzNSSGU4c0wr?=
 =?utf-8?B?VWFHd2V6endyTUxxQ3IweEJ3WVcyWkpuaVZOQTd1Z2ljeVJQd2N0UC9qc0Qy?=
 =?utf-8?B?UjlSbkpQMXNnYldNNlRNQTBYOGF1T3RlWGlXa0RlYlFJeDVCbFpUTmdCYlBS?=
 =?utf-8?B?K3dRazdEMThkUGN4TGRtdFZleGRSV3paYitBK2w4VEZmRFgweWNudmtKTS8x?=
 =?utf-8?B?T2I3TnFoUHVjdUlrNmptK0lMaEpLby9uT1liK0hlZU9lMXd6Q0pFOGpQOWVN?=
 =?utf-8?B?ZDdHd0Iyc2lGNXEvNnhoc2ZvclBjUnV0bDZXUmNqWVFwR3RqYlFvb1QxbjVF?=
 =?utf-8?B?V09GK2kyTlNIOW0vdTY3T1I5NFdrdVpmNzdLNXE3Qm1NbmlKaHR4a1FscEhS?=
 =?utf-8?B?UzRHeU5HaCswenBNQ0I0OVZzOFN1YVI4UDNLa2VjY2JSekJSTnloeEEzc2xG?=
 =?utf-8?B?emVhcGYxRkF0aEJuK3o1VG55QXlRY2JBb2lYM25oNjdxSEZ2OUdIVm8zRXlx?=
 =?utf-8?B?QjhCU2poU2ZNb2F4cWN4YkdTMWh0NWhYUU5sdGN6Y013T2JMOWlVZHZOZUZH?=
 =?utf-8?B?azJ3Nm1zUGphZThuYXByWWo2WjRRcGJMalo5eXM0ZTd5cFlWMWx2SkVQci9n?=
 =?utf-8?B?NXRIYzNmQWdGY21WUUhqd3V6ajNhLzVSblhSYU1MVERPWjhmazN4aVNIUTgv?=
 =?utf-8?B?aW1oeGY3VUN3ZWhnTXE2TzBjaDRYWUtkL21OTFB0cDVjUWp4ZHAyZ2tSd1V2?=
 =?utf-8?B?Y2hqUDhvUWx1ZlY5Z2FiRVlpbmZLci9CRFBjeDZYOEZ4TTU5ZVN3VVVZZFRM?=
 =?utf-8?B?L0ZsTzN3NU5BcEwyczJxTGVGbmV0cW1QNGg0ajVrM01meXEvWUpMZm5nbSth?=
 =?utf-8?B?ZWhnbXNvdFU3QVJqYWRJcW9GdHRsb2s0Unl0aWVIZEJtSDl5d3BHYXVPRXFY?=
 =?utf-8?B?Y3BMZ0kySkt2WHZZcmI5bnlWSWo4YS9vNmwwK3VMOHkwaXR3bVdsZWk1cnp3?=
 =?utf-8?B?bmNCOEVCRkVUcktmY3ZMQUlDL0psNkxNRk9keUE4S1AwS1RGdHJ2KzV4R2x6?=
 =?utf-8?B?Z3c0T3lxYVkyekhzZmtwVWl6UEowMFZ5ejVidlNJNTExNUMrVE8xaUJRY3B3?=
 =?utf-8?B?c3cwRDlxZ2RicllmdkxEL25raXVOb0wyZHN4MnhyZTZQVnhnQXE2TG50WURp?=
 =?utf-8?B?cjJYZmpoR2lkVTV6UlRYR2UvSGNSZGdZakVQOU9qNDZicEN1ZUZWQ3gvOWlk?=
 =?utf-8?B?WEdlNjBoM1d2UnhTYVh2MUc3SjkvZWlpMEhGdmZQU0tkTzRybkE0VTluYm92?=
 =?utf-8?B?elVvM3djaWVIODFLWDEzZ0prRCt6TEZFQ1drV2p3V1BhVzgwQUVtZVpXaHNX?=
 =?utf-8?B?MTlSWGE1MmZGY2s4UkROMDg2QzhQWjhyenhZWlJrOXdFL2d0Vm5JTWNITGZT?=
 =?utf-8?B?Mkw0elg2QXd3VWtON3V3QmkyeVk3S0dtSDJjYW9VRzVJVDM1T2FJSE1qVFA3?=
 =?utf-8?B?cnY4VXZnWEtLY0dIVUM2Vlg5QmhaMndGM05EU3JEQWRtK05GUkpINUdoSGNs?=
 =?utf-8?B?bDEzdzByakdFNGxWUWExZ2RCcUErYlJ6bWFXSHJ4MWFSTVQ0b3d0WjRYUTgv?=
 =?utf-8?B?cXZjdXZnQjh4R2t4eXlDb1JOZGFKelYvODFYWThBd2s5QnBYZy9aaTZqNEpa?=
 =?utf-8?B?UnFUWFB6SDJockN2RkxDQ0hxSERNeXlJUENSZWI4L2F5ODBiQzI0eEQxc2Jp?=
 =?utf-8?B?cXNhT2lteFRUcjk1Wmk0QmRXOW82YVkxcEl1RGN0bzBmS3ZGOXI3OWpxUFpp?=
 =?utf-8?B?ZktHVEE1ZDIwZml6MFRpeHZYVlY2M1lsRTRKSDdYa0lGOFpyUUlXY2xZS2M5?=
 =?utf-8?B?NmhkSUZPUmZOdnhtbDlxN1p2cTU1S2JMb1pCQ0FnWlJZczVwWjV3TlB1cElO?=
 =?utf-8?B?Rk1NWnhnZG51eE04dlA5SjEwODQ5ditxZE5TcmpSNTFBSEF2ZktRUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 895c6da1-0d8a-4ddd-3d24-08df56df580a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:02:16.5464
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9vQSat+KwNl62u9+dxUPCHdmxzvJCPGq7GSHirmv6XdzHGUBs4HgC90s5oPLEbN20/V/jTOFqHWadx/4KD6ysg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5809
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:02:26 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25341

On 26.11.26 11:30, Quirin Gylstorff wrote:
> Add dracut builds for qemu-amd64 and qemu-arm64 with the security
> extension, separate home and factory reset, and run the secure boot
> LAVA test on them as a simple boot test.
> 
> The dracut images are deployed under <pipeline id>-dracut (via
> deploy_suffix), so that they do not overwrite the artifacts of the
> initramfs-tools images of the same target, which the test templates
> look up by pipeline id. The SWUpdate tests are not run for dracut yet.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml | 69 +++++++++++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 66 insertions(+), 3 deletions(-)
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index bf21e744..4a386083 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -27,6 +27,12 @@ variables:
>    separate_home_partition: disable
>    factory_reset: disable
>    no_kernel: disable
> +  dracut: disable
> +  ftpm_stmm: disable

ftpm_stmm depended on latest backported QEMU on all runners. I've lost
track where we are now with that update, though. Do we need to ping all
lab owner once more, or can we check this centrally?

BTW, does dracut on arm64 require ftpm_stmm?

Jan

> +  # appended to the pipeline id of the deployed artifacts, to keep variants of
> +  # the same target apart
> +  # deploy-cip-core.sh and submit_lava.sh only use the id as a path segment
> +  deploy_suffix: ""
>  
>  stages:
>    - build
> @@ -66,6 +72,8 @@ default:
>      - if [ "${release}" = "trixie" ]; then base_yaml="${base_yaml}:kas/opt/trixie.yml"; fi
>      - if [ "${release}" = "forky" ]; then base_yaml="${base_yaml}:kas/opt/forky.yml"; fi
>      - if [ "${release}" = "sid" ]; then base_yaml="${base_yaml}:kas/opt/sid.yml"; fi
> +    - if [ "${dracut}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/dracut.yml"; fi
> +    - if [ "${ftpm_stmm}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/ftpm-stmm.yml"; fi
>      - if [ "${encrypt}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/encrypt-data.yml"; fi
>      - if [ "${factory_reset}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/factory-reset.yml"; fi
>      - if [ "${watchdog}" = "disable" ]; then base_yaml="${base_yaml}:kas/opt/disable-watchdog.yml"; fi
> @@ -74,7 +82,7 @@ default:
>      - if [ "${no_kernel}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/no_kernel.yml:kas/opt/targz.yml"; fi
>      - echo "Building ${base_yaml}"
>      - kas build ${base_yaml}
> -    - if [ "${deploy}" = "enable" ]; then scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} wic; fi
> +    - if [ "${deploy}" = "enable" ]; then scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID}${deploy_suffix} wic; fi
>      - if [ "${build_updates}" = "enable" ]; then
>            mkdir build/previous-image;
>            if [ "${extension}" = "security" ] || [ "${extension}" = "ebg-secure-boot-snakeoil" ]; then
> @@ -93,7 +101,7 @@ default:
>            for swu in build/previous-image/*-broken.swu; do
>                mv "$swu" build/tmp/deploy/images/${target};
>            done;
> -          scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} swus;
> +          scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID}${deploy_suffix} swus;
>        fi
>  
>  # base image
> @@ -271,6 +279,43 @@ build:qemu-amd64-swupdate:
>      use_rt: disable
>      factory_reset: enable
>  
> +build:qemu-amd64-dracut:
> +  extends:
> +    - .build_base
> +  variables:
> +    target: qemu-amd64
> +    extension: security
> +    dracut: enable
> +    use_rt: disable
> +    separate_home_partition: enable
> +    factory_reset: enable
> +    deploy: enable
> +    deploy_suffix: "-dracut"
> +
> +build:qemu-arm64-dracut:
> +  extends:
> +    - .build_base
> +  variables:
> +    target: qemu-arm64
> +    extension: security
> +    dracut: enable
> +    use_rt: disable
> +    separate_home_partition: enable
> +    factory_reset: enable
> +    deploy: enable
> +    deploy_suffix: "-dracut"
> +
> +build:qemu-arm64-dracut-ftpm:
> +  extends:
> +    - .build_base
> +  variables:
> +    target: qemu-arm64
> +    extension: security
> +    dracut: enable
> +    ftpm_stmm: enable
> +    use_rt: disable
> +    encrypt: enable
> +
>  build:ti-am62px-sk-secure-boot:
>    extends:
>      - .build_base
> @@ -479,7 +524,7 @@ build:qemu-arm-base-forky:
>    tags:
>      - small
>    script:
> -    - scripts/submit_lava.sh ${test_function} ${target} ${CI_COMMIT_SHORT_SHA} ${release} ${CI_PIPELINE_ID} ${iec_test_timeout}
> +    - scripts/submit_lava.sh ${test_function} ${target} ${CI_COMMIT_SHORT_SHA} ${release} ${CI_PIPELINE_ID}${deploy_suffix} ${iec_test_timeout}
>    artifacts:
>      name: "$CI_JOB_NAME"
>      when: always
> @@ -553,6 +598,24 @@ test:x86-uefi-swupdate:
>      target: x86-uefi
>      test_function: swupdate
>  
> +test:qemu-amd64-dracut-secure-boot:
> +  extends:
> +    - .test-cip-core
> +  needs: ["build:qemu-amd64-dracut"]
> +  variables:
> +    target: qemu-amd64
> +    test_function: secure-boot
> +    deploy_suffix: "-dracut"
> +
> +test:qemu-arm64-dracut-secure-boot:
> +  extends:
> +    - .test-cip-core
> +  needs: ["build:qemu-arm64-dracut"]
> +  variables:
> +    target: qemu-arm64
> +    test_function: secure-boot
> +    deploy_suffix: "-dracut"
> +
>  test:qemu-amd64-swupdate-kernel-panic:
>    extends:
>      - .test-cip-core

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
