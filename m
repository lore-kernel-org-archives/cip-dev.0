Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25319.1796921351639499340
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:49:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=LbP/jlJY;
 spf=pass (domain: siemens.com, ip: 52.101.83.70, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dsA9z099dXBpUI6+2r+wB+URBcPvRREafwi7VODnyE/riEHnE/J3FqBRlnKf3V5mc7gvqgHvCiSBXeauXpmBNykwkvdkPZXI81S51/WK77DyLNVnUkGejwZcQMvtFlVzCmAMwZuPHWt4c7MDqQcKnkEdP2ESr/eLcpx5fkA7S6O7Z+3sG7T9tDUIthgkkcI+cu88yY8BZBQnbvUt5/v8nITmqJdStJN1M2NgUiz8lV3iMa+cmGji6aNlIw5Dqz32PCPFUDEZG5duJOsFEqQNYuav77PVFyz2sE+DDcRJwz5EnQeFvV0hmEy7AFU7kGNe2NgYR59OjUo6loiZpyIOLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=thux3li6ldg9bttjKlILOPTGuEOgAye5gw0ziYTP8uQ=;
 b=OdD18SuXOkvBx1+pc0OKSoyrHtsTAQ23DsJLdpFwMMz9tswvOJPShxbfKd84vGcaJbo5R88Adf/PUFEJt6l8lNUzdA7xyoQBr0Ox+8lwakxFcUKOBHKuVe85U/YBUhZs7x1OpjJrKdahpMlEDXpumEcvnCCh/Gg6H+kxgGglSZgeU69DB3U3RaACG2Ru1JIySVyrpkhFpHNSSN39yY5yqyQIaUI7tUxIRhbo5dxzPz4pvrcsTuMRxgI8UH+BiyQ/gDog999hRpjK78enq3FeGYb10WLbkpHS6pQATgJhgpe86+O7PicIS1qTRRKA11LfRObfaV8WRPZh2QzuOnoniw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=thux3li6ldg9bttjKlILOPTGuEOgAye5gw0ziYTP8uQ=;
 b=LbP/jlJY63noV7TEri1exrL0c0olc31Uxd3Ed0rXoEUEO6vHPwqPUSMrGkbx0LDL2WkHpVzHEObpVwUaxJcRVrcYUz1mr7dJxpl/11ELFg/mOFMPScIZoE0e0cbURWoAwknf7zhsTqyblYRdBGVVYxjUIbUeHL2BJ7HgS8EAPEdj9NzGmXJxJqwr+mTqmXHoBOeNbF/+t5DY3ZVUpkvDjEA5mVuIDdUdg/nD67cXUk+Wc0VghThOpRLws45VBN8jwiaaxvR0eBVTug9vCbmWjFzYwVYCKEu/QOHPmh8KYy5lF/HCYnCX0AgrdZJfMtJgfWWG3hNRiVElk1N7toQDrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI0PR10MB9659.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 16:49:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:49:07 +0000
Message-ID: <30a03f56-1b64-4e3d-bdeb-34fc6bee8fe3@siemens.com>
Date: Thu, 10 Dec 2026 17:49:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 07/21] read-only-rootfs: do not mount
 LABEL=var from fstab with dracut
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-8-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-8-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0096.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI0PR10MB9659:EE_
X-MS-PublicTrafficType: Email
client-request-id: ae516b94-ebf1-4e5c-b674-825769fa5eb9
request-id: b614b54a-8384-46d7-ef16-08df56dd819e
X-MS-Office365-Filtering-Correlation-Id: b614b54a-8384-46d7-ef16-08df56dd819e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022115727099003|4143699003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: DQ5/86wcC50XFde5m2m/O7Qu2mAZ16VOrzWTjkOrFlJsbAaIyV1qABPx+Yik9AT3o0T0WD3YOxtuzScrP1hfn8/cvGLagpxNulujiEtNH01KLsXgyVAzuCNnyJo/K+sP09es5tkQmnIvxp86oa5zAZMAYg1xEH6sQYbcH9oC/Y2JGW3aXCkdS00gYmjXsrtZ4BtS4UDQRY5jGqnsyhma72A2N35iIiWFDRhIiJrc2GFLKtoN80rsWcB3Scu0evg46UzsdIzWBOJThf1BJNj2EWZ3gK5NMqVX+VTx93TYp+dQ+4dwJLWoqOdNZra8q43684UB9OVkTgxdTp/e9vwDz47nsvFTgPdWUo+Z2H16+ccZUjbhgAZ563XYSWzyFxQNE31zWVX1YMgRmTwCTGS3//YhHMRj4bK89ftMWXC+RXdmtqThALv8GdRODpE1EP0Gw2rYEzw6miWNm02gVGJ5r1hZlxam4ORaQHAp5sPih4AHx0+cQBR7rzMcpoSqbfD6Zcs0ZTrdms1mWIGx4uGFelvjkAAJXGbIac5qoVC+tdIs1HlZWyviqM9jyFrpH5t6nzXFecpMwZWP84mDgzkaC00fgEsMtfbhDfe1nY/9C9lFqN8aAFV6zi6hh1v5j1xrJ6ebkkpiakIjVO4iZ5dpyJ9E949qfK5rO1kvAYGuL5Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022115727099003)(4143699003)(56012099006)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?azFWUk9vYjVlNFpJTEpFZDh3S0lJMFM1TGxuN0IzR1JKTk1SbVBxaXpOSG5I?=
 =?utf-8?B?YjIwZTlPYjhvYi9ncG0rWmRpcUZ5Z3VxeUVWWkRtUXkzMXgzRXZSYnMyL1dU?=
 =?utf-8?B?MEdpT3JxQk4rV2ZFZ3JCZXp1RWhDUlFIV0hQZ1JIU0ZVMUV0VWZQSm9PTTYz?=
 =?utf-8?B?NThTV0JSZGxFWFB3dmx4aFZ3cEVmcnRucGIzWWVLdG9EWlBhaytRbUg0eEc4?=
 =?utf-8?B?TmdPS3doRnJEQks0UjF3SVJBU1VBNFJTdkZiaVllOEZqZmhSeHRpMy9RdGQz?=
 =?utf-8?B?eVJRTzBrYldGdU53d3JocDJwM3dUUmhGRGdMNklGNFg2Wng0Q3lsOGJZN25F?=
 =?utf-8?B?aHdXRGlwaXFQYzNBaUxpTUFDWmdNMVVVRHZjeGN5ZDdGU3pwc3BCeEFEKy9t?=
 =?utf-8?B?WDF3SVFYQ1d0RnA2MGhOTFlaTzRvczRaOGxEZ3paTElWU0lOTm83ZmEzMEJJ?=
 =?utf-8?B?Nm8wcVlEWVp0QUF0ZFFIQ2xPRElCU0tsWWZ4L3lSQ3JieEhtYWQ2OGpoUitB?=
 =?utf-8?B?QUgraktjbUtvM0RQUjVWODZjVnYwWEc5VlA1Mi9CRU13eTMyS2oyNDQyMmYw?=
 =?utf-8?B?dC90OW12QWdBeDk4bGpzUHNqMVZuTU8yV1ZsZHBKZlZoZEFEeXAvcEhpM1Iy?=
 =?utf-8?B?dktlVTNTTTVxN09IVVhPSS9Fa25LQk1yL1pGWkJ1YmR0ZG9CVXR2RlR6NjdY?=
 =?utf-8?B?RjlCa2VuTjRiMDNvYlFMMUtkMXRrb2dPY1RsekRJTWl1SHVkWWZacTh6Q3RQ?=
 =?utf-8?B?R2h2Tk53U21sekdWNG1sOEl2SG1hWk5adm54RmV4UTFuNE41RnRuV01ocmJJ?=
 =?utf-8?B?Q28yQkx1T2xxTm9RYjk0d3NPak5mMm5QeWNsSG4va3h3aEdGcVltNThDRXl5?=
 =?utf-8?B?cGR0Tkthc0NEcElUZUZLQlFDNUJudWc1MVFSR1paUFF4Y2tPbVU2ZnI2TXpN?=
 =?utf-8?B?U1Q4U2Q1c2pyOEIzL2JHQ25GYzFXYkVIZWtxUGpaOXBuUVFRK0ZhWE8zNXhL?=
 =?utf-8?B?a2Z1SDRNVythbnJLQkhSSzBncEg4R2VqcTZ2L1hvYU45cHREYkZtV2RiMGFR?=
 =?utf-8?B?S2pzVE1weHdtOUVZVVdGMFAvdDFCeFRkZmJLRUxOREFrY1phY2VEYmdDMThq?=
 =?utf-8?B?OTBwdWNaR0t6UDlXTWxndEIzOWZVR09LVGZjWC9ENmd2S1lPaCtIVmlOOGF3?=
 =?utf-8?B?WmIrZzFnQUlkNEN4WE52Nkk5M3hlSkk3L1pnSGdBclg4SnlCRmV3NThtdXYv?=
 =?utf-8?B?bSt5WVJRSFhrWFJXaWtySTdabnQ0TDdDZnhhQzFiU0xFZzFzcjJEL3BoR09m?=
 =?utf-8?B?RXlIOFZxVHkvSmhvQURyclQ0WGZvOVd5TGRrbnRhWC9mMkMxRVA2R0JHMnR1?=
 =?utf-8?B?R1BrK0YvRFlTS20raSsyZjRuT3h5OENpWHBSZVJidnB2cjlPVGdCOUZlc2ph?=
 =?utf-8?B?Y0F0TVdrdGJ4alFQZHY4UGVQSTJaVWJzNFA5S3I1MFY0UHluL0I3ZFVxRXNU?=
 =?utf-8?B?cjVKWjZNUFVNSUlkZWlHREdTZzQvaGRBclBkMVBBdzRZYytMaUNpeUxrQjl0?=
 =?utf-8?B?MFBXV3l0Y1llQ0Ixd2NXak5lWTZYS2p4cktFeFVGWm4rOUlLaVF5L3pUd3cw?=
 =?utf-8?B?aERHUXpYTFZ6VHJJSmdmZTI0SlViczFueVdjS3R6dUdaSTJxcjU1ZkpYZjkx?=
 =?utf-8?B?azB5aHlNTjdHUnAyYzZOMU05djczVUJZVzIwL2drU0VUdTNLb2RIY2l5aE4z?=
 =?utf-8?B?enlqWFM2Wk9sd2FIT21KZUxKSTFObUZlQXpVcUhQWUJaakp2ME1aYXgzZ1RX?=
 =?utf-8?B?bDFkNTBXMTBZRnh1WTZlZnRua0Fnc3phY2twdnZFSVExL3lnWFpHcS85aC9y?=
 =?utf-8?B?TUkzTlE4WVdLYkp5dXBUWU1oMW41SktBQ2VPNFMxOTRTejRvaHgxam51N0VG?=
 =?utf-8?B?VHE4REptWncrWTAyZ1E2OHZ2U3VSNmZBQXBGOUQ3ODZ4azJSdnVOVThHTUdI?=
 =?utf-8?B?eFowRnNWZmt6bmFPMW5jeHQ1eEhhb3d5NEluakhsVHhQY3pRRFlKN1V2aDFT?=
 =?utf-8?B?RjRmV1FlUlhSY0w3ZDB6cnBMeCs0bkJ0N0E2Q1BXUFI0TytxV1MwYWdaazBN?=
 =?utf-8?B?YmVYVW5hNG1PcTBJS0E4T0ovOVVZa3pOUU1VSDYrVTZPd08rVFNUbHJEbm5L?=
 =?utf-8?B?RnBVU3BPZHluZElrSDRhVHBFcks4RmhyRkNBUWRYV0NseVN4MXJkV3dwcy9P?=
 =?utf-8?B?akp3RVlPeFBoRFBIVU9iSytCcVU1WEM0ZEdvTk10dU5IU3BaY0dhUFZoUVMz?=
 =?utf-8?B?ajlvSVFITnRRR3k1SkQxaGJiOTFHa2ZFRzFudWVhVXZEQ0NmeHRvdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b614b54a-8384-46d7-ef16-08df56dd819e
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:49:07.3162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: STsJcqkDa4pCczgkXRanXwsTCacZCQ7mDmOtXSCVeE3nLsivEcXk8VzqyGhpmNtKXX9iHgKC0yUKPw4pnbjc3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9659
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:49:16 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25337

On 26.11.26 11:29, Quirin Gylstorff wrote:
> With initramfs-tools the additional LABEL=var line in the fstab is
> redundant but harmless, and it keeps /var mounted for setups with a custom
> INITRAMFS_OVERLAY_STORAGE_PATH. With dracut it fails, as it is incompatible
> with how the initrd mounts /var.
> 
> Drop the line for the dracut initramfs if the overlay storage path is
> below /var; the embedded-overlay module then mounts /var in the initrd.
> For a storage path outside /var, keep the line, as nothing else would
> mount LABEL=var.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  classes-recipe/read-only-rootfs.bbclass | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/classes-recipe/read-only-rootfs.bbclass b/classes-recipe/read-only-rootfs.bbclass
> index 945976a3..e9a31dbe 100644
> --- a/classes-recipe/read-only-rootfs.bbclass
> +++ b/classes-recipe/read-only-rootfs.bbclass
> @@ -84,6 +84,15 @@ copy_dpkg_state() {
>      run_privileged cp -a ${ROOTFSDIR}/var/lib/dpkg "$IMMUTABLE_VAR_LIB/"
>  }
>  
> +# The initramfs mounts /var. With initramfs-tools an additional fstab entry is
> +# redundant but harmless and covers custom INITRAMFS_OVERLAY_STORAGE_PATH

What is it then, redundant or actually relevant? If it is redundant,
just handle both cases the same. If not, don't state something
inconsistent here.

> +# setups; dracut fails on it. The dracut embedded-overlay module mounts the
> +# top-level directory of the storage path, so keep the entry if that is not
> +# /var.
> +FSTAB_VAR_LINE = "LABEL=var	/var		auto		defaults			0	0"
> +FSTAB_VAR_ENTRY = "${FSTAB_VAR_LINE}"
> +FSTAB_VAR_ENTRY:dracut = "${@'' if (d.getVar('INITRAMFS_OVERLAY_STORAGE_PATH') or '/var/local').strip('/').split('/')[0] == 'var' else d.getVar('FSTAB_VAR_LINE')}"
> +
>  ROOTFS_POSTPROCESS_COMMAND:append = " copy_home_to_immutable_data"
>  ROOTFS_POSTPROCESS_COMMAND:remove:separate-home-part = " copy_home_to_immutable_data"
>  copy_home_to_immutable_data() {
> @@ -109,7 +118,7 @@ image_configure_fstab() {
>      run_privileged tee '${IMAGE_ROOTFS}/etc/fstab' << EOF
>  # Begin /etc/fstab
>  /dev/root	/		auto		defaults,ro			0	0
> -LABEL=var	/var		auto		defaults			0	0
> +${FSTAB_VAR_ENTRY}
>  proc		/proc		proc		nosuid,noexec,nodev		0	0
>  sysfs		/sys		sysfs		nosuid,noexec,nodev		0	0
>  devpts		/dev/pts	devpts		gid=5,mode=620			0	0

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
